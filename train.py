"""Fine-tune an MCUNet-VWW model into a 3-class (background / person / dog) classifier.

Loads the uint8 arrays from build_dataset.py fully into memory and does all augmentation
on whole batches with tensor ops, so it is fast on CPU and needs no changes on a GPU.

Stage 1: freeze the backbone, train only the new 3-class head (--head-epochs)
Stage 2: unfreeze everything, fine-tune with SGD + cosine schedule (--epochs)

Preprocessing matches the original VWW models and therefore the existing firmware:
squash (no crop) to RES x RES, then (x/255 - 0.5) / 0.5 -> [-1, 1]  (int8 input = pixel - 128).

Usage (env A):
  python train.py --data "D:/Edge AI/datasets/vww3_96" --out runs/vww0_3cls
  python train.py ... --epochs 2 --limit 2000      # quick smoke run
"""
import argparse
import json
import math
import os
import time

import numpy as np
import torch
import torch.nn as nn
import torch.nn.functional as F

from mcunet.model_zoo import build_model
from mcunet.tinynas.nn.modules import LinearLayer

CLASSES = ["background", "person", "dog"]

# ============================================================== data


def load_split(data_dir, name, limit=None):
    x = np.load(os.path.join(data_dir, f"{name}_images.npy"), mmap_mode="r")
    lab = np.load(os.path.join(data_dir, f"{name}_labels.npz"))
    y = lab["label"]
    if limit:
        idx = np.random.RandomState(0).permutation(len(y))[:limit]
        idx.sort()
        x, y = x[idx], y[idx]
    x = torch.from_numpy(np.array(x)).permute(0, 3, 1, 2).contiguous()  # uint8 NCHW
    return x, torch.from_numpy(np.asarray(y)).long()


def normalize(x_float01):
    return (x_float01 - 0.5) / 0.5


def eval_transform(xb_uint8, res):
    """Deterministic: squash-resize to res (same as VWW's transforms.Resize((r, r)))."""
    x = xb_uint8.float() / 255.0
    if x.shape[-1] != res:
        x = F.interpolate(x, size=(res, res), mode="bilinear", align_corners=False, antialias=True)
    return normalize(x)


def train_transform(xb_uint8, res, a):
    """Random batched augmentation: crop/scale/flip (one affine warp), colour, camera simulation."""
    n, dev = xb_uint8.shape[0], xb_uint8.device
    x = xb_uint8.float() / 255.0
    if x.shape[-1] > 2 * res:  # pre-shrink so grid_sample does not alias badly
        x = F.interpolate(x, size=(2 * res, 2 * res), mode="bilinear", align_corners=False, antialias=True)

    # --- random resized crop + flip as one affine warp. area scale s in [smin, 1], aspect ratio jitter
    area = torch.empty(n, device=dev).uniform_(a.crop_min, 1.0)
    logr = torch.empty(n, device=dev).uniform_(math.log(3 / 4), math.log(4 / 3))
    sx = torch.sqrt(area * torch.exp(logr)).clamp(max=1.0)
    sy = torch.sqrt(area / torch.exp(logr)).clamp(max=1.0)
    tx = (torch.rand(n, device=dev) * 2 - 1) * (1 - sx)
    ty = (torch.rand(n, device=dev) * 2 - 1) * (1 - sy)
    flip = torch.where(torch.rand(n, device=dev) < 0.5, -1.0, 1.0)
    theta = torch.zeros(n, 2, 3, device=dev)
    theta[:, 0, 0], theta[:, 0, 2] = sx * flip, tx
    theta[:, 1, 1], theta[:, 1, 2] = sy, ty
    grid = F.affine_grid(theta, (n, 3, res, res), align_corners=False)
    x = F.grid_sample(x, grid, mode="bilinear", padding_mode="reflection", align_corners=False)

    # --- colour: brightness, contrast, saturation, gamma (per sample)
    def u(lo, hi):
        return torch.empty(n, 1, 1, 1, device=dev).uniform_(lo, hi)
    x = x * u(1 - a.jitter, 1 + a.jitter)
    mean = x.mean(dim=(1, 2, 3), keepdim=True)
    x = (x - mean) * u(1 - a.jitter, 1 + a.jitter) + mean
    gray = x.mean(dim=1, keepdim=True)
    x = (x - gray) * u(1 - a.jitter, 1 + a.jitter) + gray
    x = x.clamp(0, 1) ** u(0.7, 1.4)

    # --- camera simulation (OV7670 -> RGB565): blur, sensor noise, 5/6/5-bit quantisation
    if a.cam_p > 0:
        m = (torch.rand(n, 1, 1, 1, device=dev) < a.cam_p * 0.5).float()
        x = m * F.avg_pool2d(F.pad(x, (1, 1, 1, 1), mode="replicate"), 3, stride=1) + (1 - m) * x
        m = (torch.rand(n, 1, 1, 1, device=dev) < a.cam_p).float()
        x = x + m * torch.randn_like(x) * u(0.0, 0.04)
        m = (torch.rand(n, 1, 1, 1, device=dev) < a.cam_p).float()
        levels = torch.tensor([31.0, 63.0, 31.0], device=dev).view(1, 3, 1, 1)
        q = torch.round(x.clamp(0, 1) * levels) / levels
        x = m * q + (1 - m) * x
    return normalize(x.clamp(0, 1))


def balanced_sampler_weights(y, alpha):
    """Per-sample weights ~ count(class)^-alpha. alpha=0: natural, 1: fully class-balanced."""
    cnt = torch.bincount(y, minlength=len(CLASSES)).float()
    return (cnt ** -alpha)[y]


# ============================================================== model


def make_model(net_id, n_classes, dropout):
    model, res, _ = build_model(net_id, pretrained=True)
    in_f = model.classifier.linear.in_features
    model.classifier = LinearLayer(in_f, n_classes, dropout_rate=dropout)
    return model, res


def param_groups(model, wd):
    decay, no_decay = [], []
    for name, p in model.named_parameters():
        if not p.requires_grad:
            continue
        (no_decay if p.ndim <= 1 else decay).append(p)  # no weight decay on BN and biases
    return [{"params": decay, "weight_decay": wd}, {"params": no_decay, "weight_decay": 0.0}]


# ============================================================== eval


@torch.no_grad()
def evaluate(model, x, y, res, dev, bs=1024):
    model.eval()
    k = len(CLASSES)
    conf = torch.zeros(k, k, dtype=torch.long)
    loss_sum = 0.0
    for i in range(0, len(y), bs):
        xb = eval_transform(x[i:i + bs].to(dev), res)
        yb = y[i:i + bs].to(dev)
        out = model(xb)
        loss_sum += F.cross_entropy(out, yb, reduction="sum").item()
        pred = out.argmax(1)
        conf += torch.bincount((yb * k + pred).cpu(), minlength=k * k).view(k, k)
    recall = (conf.diag().float() / conf.sum(1).clamp(min=1).float()).tolist()
    return {
        "loss": loss_sum / len(y),
        "acc": conf.diag().sum().item() / len(y),
        "bal_acc": float(np.mean(recall)),
        "recall": dict(zip(CLASSES, recall)),
        "confusion": conf.tolist(),
    }


def fmt(m):
    r = " ".join(f"{c[:3]}={v * 100:.1f}" for c, v in m["recall"].items())
    return f"loss {m['loss']:.3f} acc {m['acc'] * 100:.2f} bal {m['bal_acc'] * 100:.2f} [{r}]"


# ============================================================== train


def run_epochs(model, opt, sched_fn, x, y, w, res, a, dev, epochs, start_step, total_steps, tag, xv, yv, log,
               state):
    steps_per_epoch = len(y) // a.batch_size
    step = start_step
    for ep in range(epochs):
        model.train()
        if tag == "head":  # frozen backbone: keep its BN statistics fixed
            for mod in model.modules():
                if isinstance(mod, nn.modules.batchnorm._BatchNorm):
                    mod.eval()
        idx = torch.multinomial(w, steps_per_epoch * a.batch_size, replacement=True)
        t0, run_loss, run_correct = time.time(), 0.0, 0
        for s in range(steps_per_epoch):
            lr = sched_fn(step)
            for g in opt.param_groups:
                g["lr"] = lr
            bi = idx[s * a.batch_size:(s + 1) * a.batch_size]
            xb = train_transform(x[bi].to(dev, non_blocking=True), res, a).contiguous(
                memory_format=torch.channels_last)
            yb = y[bi].to(dev, non_blocking=True)
            out = model(xb)
            loss = F.cross_entropy(out, yb, label_smoothing=a.label_smoothing)
            opt.zero_grad(set_to_none=True)
            loss.backward()
            opt.step()
            run_loss += loss.item()
            run_correct += (out.argmax(1) == yb).sum().item()
            step += 1
        dt = time.time() - t0
        m = evaluate(model, xv, yv, res, dev)
        n_seen = steps_per_epoch * a.batch_size
        line = (f"[{tag} {ep + 1}/{epochs}] lr {lr:.4f} train loss {run_loss / steps_per_epoch:.3f} "
                f"acc {run_correct / n_seen * 100:.2f} | val {fmt(m)} | {dt:.0f}s ({n_seen / dt:.0f} img/s)")
        print(line, flush=True)
        log.write(json.dumps({"stage": tag, "epoch": ep + 1, "lr": lr, "train_loss": run_loss / steps_per_epoch,
                              "val": m, "sec": dt}) + "\n")
        log.flush()
        if m["bal_acc"] > state["best"]:
            state["best"] = m["bal_acc"]
            save_ckpt(model, a, res, os.path.join(a.out, "best.pth"), {"stage": tag, "epoch": ep + 1, "val": m})
    return step


def save_ckpt(model, a, res, path, info):
    cfg = model.config
    torch.save({"state_dict": model.state_dict(), "config": cfg, "classes": CLASSES, "resolution": res,
                "net_id": a.net_id, "info": info}, path)
    with open(os.path.join(a.out, "net_config.json"), "w") as f:
        json.dump(cfg, f, indent=2)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--data", required=True)
    ap.add_argument("--out", required=True)
    ap.add_argument("--net-id", default="mcunet-vww0")
    ap.add_argument("--res", type=int, default=0, help="override input resolution (0 = model default)")
    ap.add_argument("--head-epochs", type=int, default=3)
    ap.add_argument("--epochs", type=int, default=40)
    ap.add_argument("--batch-size", type=int, default=256)
    ap.add_argument("--lr", type=float, default=0.05)
    ap.add_argument("--head-lr", type=float, default=0.05)
    ap.add_argument("--wd", type=float, default=4e-5)
    ap.add_argument("--warmup-epochs", type=float, default=1.0)
    ap.add_argument("--dropout", type=float, default=0.2)
    ap.add_argument("--label-smoothing", type=float, default=0.1)
    ap.add_argument("--balance-alpha", type=float, default=0.5,
                    help="class-balanced sampling strength (0 natural, 1 fully balanced)")
    ap.add_argument("--crop-min", type=float, default=0.6, help="min area kept by random crop")
    ap.add_argument("--jitter", type=float, default=0.3, help="brightness/contrast/saturation jitter")
    ap.add_argument("--cam-p", type=float, default=0.5, help="probability of each camera-simulation effect")
    ap.add_argument("--limit", type=int, default=0, help="use only N train images (smoke test)")
    ap.add_argument("--extra", nargs="*", default=[],
                    help="extra train sets from build_dataset.py add-extra, e.g. --extra stanford_dogs")
    ap.add_argument("--threads", type=int, default=0)
    ap.add_argument("--seed", type=int, default=0)
    a = ap.parse_args()

    torch.manual_seed(a.seed)
    np.random.seed(a.seed)
    if a.threads:
        torch.set_num_threads(a.threads)
    dev = torch.device("cuda" if torch.cuda.is_available() else "cpu")
    os.makedirs(a.out, exist_ok=True)
    with open(os.path.join(a.out, "args.json"), "w") as f:
        json.dump(vars(a), f, indent=2)

    x, y = load_split(a.data, "train", a.limit or None)
    for name in a.extra:  # extra train-only images (val/test stay COCO)
        xe, ye = load_split(a.data, f"extra_{name}")
        print(f"extra {name}: {len(ye)} images {torch.bincount(ye, minlength=len(CLASSES)).tolist()}")
        x, y = torch.cat([x, xe]), torch.cat([y, ye])
    xv, yv = load_split(a.data, "val")
    xt, yt = load_split(a.data, "test")
    print(f"device {dev} threads {torch.get_num_threads()} | train {len(y)} {torch.bincount(y).tolist()} "
          f"val {len(yv)} {torch.bincount(yv).tolist()} test {len(yt)} {torch.bincount(yt).tolist()}")
    if dev.type == "cuda":
        x, y, xv, yv = x.to(dev), y.to(dev), xv.to(dev), yv.to(dev)
    w = balanced_sampler_weights(y, a.balance_alpha).to(y.device)

    model, res = make_model(a.net_id, len(CLASSES), a.dropout)
    res = a.res or res
    model = model.to(dev, memory_format=torch.channels_last)  # ~15% faster on CPU
    print(f"model {a.net_id} res {res} params {sum(p.numel() for p in model.parameters()) / 1e6:.3f}M")
    log = open(os.path.join(a.out, "log.jsonl"), "w")
    state = {"best": -1.0}
    steps_per_epoch = len(y) // a.batch_size

    # ---- stage 1: head only
    if a.head_epochs > 0:
        for p in model.parameters():
            p.requires_grad = False
        for p in model.classifier.parameters():
            p.requires_grad = True
        opt = torch.optim.SGD(param_groups(model, a.wd), lr=a.head_lr, momentum=0.9, nesterov=True)
        run_epochs(model, opt, lambda s: a.head_lr, x, y, w, res, a, dev, a.head_epochs, 0, 0, "head", xv, yv,
                   log, state)
        for p in model.parameters():
            p.requires_grad = True

    # ---- stage 2: full fine-tune, linear warmup + cosine decay
    total = a.epochs * steps_per_epoch
    warm = int(a.warmup_epochs * steps_per_epoch)

    def sched(step):
        if step < warm:
            return a.lr * (step + 1) / warm
        return 0.5 * a.lr * (1 + math.cos(math.pi * (step - warm) / max(1, total - warm)))

    opt = torch.optim.SGD(param_groups(model, a.wd), lr=a.lr, momentum=0.9, nesterov=True)
    run_epochs(model, opt, sched, x, y, w, res, a, dev, a.epochs, 0, total, "full", xv, yv, log, state)
    save_ckpt(model, a, res, os.path.join(a.out, "last.pth"), {"stage": "full", "epoch": a.epochs})

    # ---- final test on COCO val2017 with the best-on-val checkpoint
    ck = torch.load(os.path.join(a.out, "best.pth"), map_location=dev)
    model.load_state_dict(ck["state_dict"])
    mt = evaluate(model, xt, yt, res, dev)
    print(f"best ({ck['info']['stage']} ep {ck['info']['epoch']}) TEST {fmt(mt)}")
    print("confusion (rows = true, cols = pred):", CLASSES)
    for c, row in zip(CLASSES, mt["confusion"]):
        print(f"  {c:10s} {row}")
    with open(os.path.join(a.out, "test_metrics.json"), "w") as f:
        json.dump({"best": ck["info"], "test": mt}, f, indent=2)


if __name__ == "__main__":
    main()
