"""Build a VWW-style background / person / dog dataset from COCO 2017.

Three steps (all in env A):

  1. select : read the COCO annotations, label every image, apply class caps, split
              -> {out}/selection.json
  2. fetch  : download only the selected JPEGs, many in parallel (the COCO server
              is slow per connection, but parallel connections scale)
              -> {coco}/train2017/*.jpg, {coco}/val2017/*.jpg
  3. build  : decode + squash each image to SIZE x SIZE (same as VWW's Resize((r, r)), no
              crop, so the object stays in frame), save uint8 arrays for in-memory training

  python build_dataset.py select --coco "D:/Edge AI/datasets/coco2017" --out "D:/Edge AI/datasets/vww3_96"
  python build_dataset.py fetch  --coco "D:/Edge AI/datasets/coco2017" --out "D:/Edge AI/datasets/vww3_96"
  python build_dataset.py build  --coco "D:/Edge AI/datasets/coco2017" --out "D:/Edge AI/datasets/vww3_96"

Labelling, per image (area fraction = largest box of that class / image area):
  person     : max person box >= --min-frac
  dog        : max dog box    >= --min-frac
  background : no person and no dog annotation at all (any size)
  dropped    : person/dog present but ALL their boxes are below --min-frac (ambiguous)
  one big    : e.g. big dog + tiny background person -> labelled by the big one (dog)
  both       : person and dog both large -> primary label = class with the larger box;
               a multi-hot label is stored too (for an optional sigmoid/BCE training later)

Splits: train / val (held out from COCO train2017) / test (COCO val2017, uncapped).

Output of build (in --out):
  {split}_images.npy   uint8 [N, SIZE, SIZE, 3] RGB
  {split}_labels.npz   label [N] int64, multihot [N, 3] uint8, image_id, person_frac, dog_frac
  meta.json            classes, counts, settings
  preview_{split}.jpg  16 random samples per class (one row per class) for a visual check
"""
import argparse
import io
import json
import os
import random
import tarfile
import time
import urllib.request
import zipfile
from collections import Counter
from concurrent.futures import ThreadPoolExecutor, as_completed
from multiprocessing import Pool

import numpy as np
from PIL import Image
from tqdm import tqdm

CLASSES = ["background", "person", "dog"]
COCO_URL = "http://images.cocodataset.org/{split}2017/{file_name}"
SPLIT_SRC = {"train": "train", "val": "train", "test": "val"}  # our split -> COCO split

# ============================================================== 1. select


def load_instances(coco_dir, coco_split):
    name = f"annotations/instances_{coco_split}2017.json"
    extracted = os.path.join(coco_dir, name)
    if os.path.exists(extracted):
        with open(extracted, "r", encoding="utf-8") as f:
            return json.load(f)
    with zipfile.ZipFile(os.path.join(coco_dir, "annotations_trainval2017.zip")) as z:
        with z.open(name) as f:
            return json.load(f)


def label_images(inst, min_frac):
    imgs = {im["id"]: im for im in inst["images"]}
    cat_name = {c["id"]: c["name"] for c in inst["categories"]}
    best = {iid: {"person": 0.0, "dog": 0.0} for iid in imgs}
    present = {iid: set() for iid in imgs}
    for a in inst["annotations"]:
        iid = a["image_id"]
        cname = cat_name[a["category_id"]]
        present[iid].add(cname)
        if cname in best[iid]:
            im = imgs[iid]
            frac = a["bbox"][2] * a["bbox"][3] / float(im["width"] * im["height"])
            best[iid][cname] = max(best[iid][cname], frac)

    out, dropped = [], Counter()
    for iid, im in imgs.items():
        pf, df = best[iid]["person"], best[iid]["dog"]
        has_p, has_d = "person" in present[iid], "dog" in present[iid]
        big_p, big_d = pf >= min_frac, df >= min_frac
        if not has_p and not has_d:
            label = 0
        elif not big_p and not big_d:
            # a person/dog is present but every box is too small to be a reliable label
            dropped["too_small"] += 1
            continue
        elif big_p and big_d:
            label = 1 if pf >= df else 2
        else:
            label = 1 if big_p else 2
        out.append({
            "image_id": iid, "file_name": im["file_name"], "label": label,
            "multihot": [int(label == 0), int(big_p), int(big_d)],
            "person_frac": round(pf, 5), "dog_frac": round(df, 5),
            "other_cats": sorted(present[iid] - {"person", "dog"}),
        })
    out.sort(key=lambda r: r["image_id"])  # deterministic before the seeded shuffle
    return out, dropped


def counts(records):
    c = Counter(r["label"] for r in records)
    return {CLASSES[k]: c.get(k, 0) for k in range(len(CLASSES))}


def cmd_select(args):
    rng = random.Random(args.seed)
    recs, dropped = label_images(load_instances(args.coco, "train"), args.min_frac)
    print("train2017 labelled:", counts(recs), "dropped:", dict(dropped))
    rng.shuffle(recs)
    caps = {0: args.max_background, 1: args.max_person, 2: None}
    train, val = [], []
    for c in range(len(CLASSES)):
        pool = [r for r in recs if r["label"] == c][:caps[c]]  # cap first, then hold out val
        n_val = max(1, int(round(len(pool) * args.val_frac)))
        val += pool[:n_val]
        train += pool[n_val:]
    rng.shuffle(train)

    test, dropped_t = label_images(load_instances(args.coco, "val"), args.min_frac)
    print("val2017 labelled:", counts(test), "dropped:", dict(dropped_t))

    sel = {"classes": CLASSES, "settings": {k: v for k, v in vars(args).items() if k != "func"},
           "splits": {"train": train, "val": val, "test": test}}
    os.makedirs(args.out, exist_ok=True)
    with open(os.path.join(args.out, "selection.json"), "w") as f:
        json.dump(sel, f)
    for name, recs_ in sel["splits"].items():
        both = sum(1 for r in recs_ if r["multihot"][1] and r["multihot"][2])
        print(f"{name:5s} n={len(recs_):6d} {counts(recs_)}  both_person_and_dog={both}")
    bg = Counter(c for r in train if r["label"] == 0 for c in r["other_cats"])
    print("top categories inside train background (hard negatives):", bg.most_common(10))


# ============================================================== 2. fetch


def _download(url, dst, retries=5):
    for attempt in range(retries):
        try:
            tmp = dst + ".part"
            with urllib.request.urlopen(url, timeout=60) as r, open(tmp, "wb") as f:
                f.write(r.read())
            os.replace(tmp, dst)
            return True
        except Exception:
            time.sleep(2 * (attempt + 1))
    return False


def cmd_fetch(args):
    with open(os.path.join(args.out, "selection.json")) as f:
        sel = json.load(f)
    jobs = []
    for name, recs in sel["splits"].items():
        coco_split = SPLIT_SRC[name]
        d = os.path.join(args.coco, f"{coco_split}2017")
        os.makedirs(d, exist_ok=True)
        for r in recs:
            dst = os.path.join(d, r["file_name"])
            if not os.path.exists(dst):
                jobs.append((COCO_URL.format(split=coco_split, file_name=r["file_name"]), dst))
    print(f"{len(jobs)} images to download ({args.threads} parallel connections)")
    failed = []
    with ThreadPoolExecutor(args.threads) as ex:
        futs = {ex.submit(_download, u, d): u for u, d in jobs}
        for fut in tqdm(as_completed(futs), total=len(futs), desc="fetch", unit="img"):
            if not fut.result():
                failed.append(futs[fut])
    print(f"failed: {len(failed)}" + ("" if not failed else " (re-run fetch to retry) e.g. " + failed[0]))


# ============================================================== 3. build

_src_dir = None
_size = None


def _init_worker(src_dir, size):
    global _src_dir, _size
    _src_dir, _size = src_dir, size


def _load(file_name):
    im = Image.open(os.path.join(_src_dir, file_name))
    im.draft("RGB", (_size * 2, _size * 2))  # fast DCT-domain downscale while decoding the JPEG
    im = im.convert("RGB").resize((_size, _size), Image.BILINEAR, reducing_gap=2.0)
    return np.asarray(im, dtype=np.uint8)


def decode_all(src_dir, file_names, size, workers, desc):
    arr = np.empty((len(file_names), size, size, 3), dtype=np.uint8)
    with Pool(workers, initializer=_init_worker, initargs=(src_dir, size)) as pool:
        for i, img in enumerate(tqdm(pool.imap(_load, file_names, chunksize=64),
                                     total=len(file_names), desc=desc)):
            arr[i] = img
    return arr


def save_preview(path, records, images, per_class=16):
    size = images.shape[1]
    sheet = Image.new("RGB", (per_class * size, len(CLASSES) * size))
    rng = random.Random(0)
    for c in range(len(CLASSES)):
        idx = [i for i, r in enumerate(records) if r["label"] == c]
        for k, i in enumerate(rng.sample(idx, min(per_class, len(idx)))):
            sheet.paste(Image.fromarray(images[i]), (k * size, c * size))
    sheet.save(path, quality=90)


def cmd_build(args):
    with open(os.path.join(args.out, "selection.json")) as f:
        sel = json.load(f)
    meta = {"classes": CLASSES, "size": args.size, "select_settings": sel["settings"], "splits": {}}
    for name, recs in sel["splits"].items():
        src = os.path.join(args.coco, f"{SPLIT_SRC[name]}2017")
        missing = [r["file_name"] for r in recs if not os.path.exists(os.path.join(src, r["file_name"]))]
        if missing:
            raise SystemExit(f"{len(missing)} images missing in {src}; run `fetch` first (e.g. {missing[0]})")
        images = decode_all(src, [r["file_name"] for r in recs], args.size, args.workers, f"build {name}")
        np.save(os.path.join(args.out, f"{name}_images.npy"), images)
        np.savez(os.path.join(args.out, f"{name}_labels.npz"),
                 label=np.array([r["label"] for r in recs], dtype=np.int64),
                 multihot=np.array([r["multihot"] for r in recs], dtype=np.uint8),
                 image_id=np.array([r["image_id"] for r in recs], dtype=np.int64),
                 person_frac=np.array([r["person_frac"] for r in recs], dtype=np.float32),
                 dog_frac=np.array([r["dog_frac"] for r in recs], dtype=np.float32))
        save_preview(os.path.join(args.out, f"preview_{name}.jpg"), recs, images)
        meta["splits"][name] = {"n": len(recs), "counts": counts(recs)}
        print(name, meta["splits"][name])
    with open(os.path.join(args.out, "meta.json"), "w") as f:
        json.dump(meta, f, indent=2)
    print("done ->", args.out)


# ============================================================== 4. add-extra (e.g. Stanford Dogs)


def _load_bytes(data, size=None):
    im = Image.open(io.BytesIO(data))
    s = size or _size
    im.draft("RGB", (s * 2, s * 2))
    im = im.convert("RGB").resize((s, s), Image.BILINEAR, reducing_gap=2.0)
    return np.asarray(im, dtype=np.uint8)


def cmd_add_extra(args):
    """Add extra TRAIN images of one class from a .tar of JPEGs (folders = sub-categories, e.g. breeds).

    Samples --n images spread evenly over the sub-folders (seeded), squashes them to SIZE x SIZE and
    writes extra_{name}_images.npy / extra_{name}_labels.npz. train.py --extra {name} adds them to
    the training set. val/test are untouched (stay COCO), so results stay comparable across runs.
    """
    label = CLASSES.index(args.label)
    with tarfile.open(args.tar) as tf:
        members = [m for m in tf.getmembers() if m.isfile() and m.name.lower().endswith((".jpg", ".jpeg"))]
        groups = {}
        for m in members:
            groups.setdefault(os.path.dirname(m.name), []).append(m)
        rng = random.Random(args.seed)
        for g in groups.values():
            g.sort(key=lambda m: m.name)
            rng.shuffle(g)
        # round-robin over sub-folders until n images are picked -> even spread over breeds
        picked, k = [], 0
        while len(picked) < min(args.n, len(members)):
            for g in groups.values():
                if k < len(g) and len(picked) < args.n:
                    picked.append(g[k])
            k += 1
        picked.sort(key=lambda m: m.offset_data)  # sequential tar reads
        print(f"{len(members)} images in {len(groups)} folders -> picked {len(picked)}")
        blobs = [tf.extractfile(m).read() for m in tqdm(picked, desc="read tar")]
    _init_worker(None, args.size)
    arr = np.empty((len(blobs), args.size, args.size, 3), dtype=np.uint8)
    with Pool(args.workers, initializer=_init_worker, initargs=(None, args.size)) as pool:
        for i, img in enumerate(tqdm(pool.imap(_load_bytes, blobs, chunksize=32), total=len(blobs),
                                     desc=f"decode {args.name}")):
            arr[i] = img
    n = len(arr)
    np.save(os.path.join(args.out, f"extra_{args.name}_images.npy"), arr)
    mh = np.zeros((n, len(CLASSES)), dtype=np.uint8)
    mh[:, label] = 1
    np.savez(os.path.join(args.out, f"extra_{args.name}_labels.npz"), label=np.full(n, label, dtype=np.int64),
             multihot=mh, source=np.array([m.name for m in picked]))
    sheet = Image.new("RGB", (16 * args.size, 2 * args.size))
    for j, i in enumerate(random.Random(0).sample(range(n), min(32, n))):
        sheet.paste(Image.fromarray(arr[i]), ((j % 16) * args.size, (j // 16) * args.size))
    sheet.save(os.path.join(args.out, f"preview_extra_{args.name}.jpg"), quality=90)
    print(f"wrote extra_{args.name}: {n} x '{args.label}' -> {args.out}")


# ============================================================== cli


def main():
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest="cmd", required=True)
    common = argparse.ArgumentParser(add_help=False)
    common.add_argument("--coco", required=True, help="COCO 2017 root (holds annotations_trainval2017.zip)")
    common.add_argument("--out", required=True, help="dataset output dir")

    s = sub.add_parser("select", parents=[common])
    s.add_argument("--min-frac", type=float, default=0.025,
                   help="min largest-box area / image area for a person/dog label (VWW used 0.005)")
    s.add_argument("--max-person", type=int, default=15000, help="cap on person images from train2017")
    s.add_argument("--max-background", type=int, default=15000, help="cap on background images from train2017")
    s.add_argument("--val-frac", type=float, default=0.05, help="fraction held out as val (after capping)")
    s.add_argument("--seed", type=int, default=0)
    s.set_defaults(func=cmd_select)

    f = sub.add_parser("fetch", parents=[common])
    f.add_argument("--threads", type=int, default=32)
    f.set_defaults(func=cmd_fetch)

    b = sub.add_parser("build", parents=[common])
    b.add_argument("--size", type=int, default=96, help="stored resolution (training resizes to model res)")
    b.add_argument("--workers", type=int, default=max(1, os.cpu_count() - 2))
    b.set_defaults(func=cmd_build)

    e = sub.add_parser("add-extra")
    e.add_argument("--out", required=True, help="dataset dir (same as build --out)")
    e.add_argument("--tar", required=True, help=".tar of JPEGs, e.g. Stanford Dogs images.tar")
    e.add_argument("--name", required=True, help="short name, e.g. stanford_dogs")
    e.add_argument("--label", required=True, choices=CLASSES)
    e.add_argument("--n", type=int, default=8000)
    e.add_argument("--size", type=int, default=96)
    e.add_argument("--workers", type=int, default=max(1, os.cpu_count() - 2))
    e.add_argument("--seed", type=int, default=0)
    e.set_defaults(func=cmd_add_extra)

    args = ap.parse_args()
    args.func(args)


if __name__ == "__main__":
    main()
