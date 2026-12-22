"""Convert a trained checkpoint (train.py) to a fully-int8 TFLite model and verify it.

Runs in env B (Python 3.7, TF 1.15). multiclass/tools must be first on PATH, for the
toco_from_protos wrapper:
  PATH="/d/Edge AI/TinyEngine/multiclass/tools:$PATH" \
    "D:/Edge AI/TinyEngine/.venv-tf115/Scripts/python.exe" export_tflite.py \
    --ckpt runs/vww0_3cls/best.pth --data "D:/Edge AI/datasets/vww3_96"

Steps
  1. rebuild the network from the config stored in the checkpoint, load the weights
  2. calibrate with --n-calib class-balanced TRAIN images (same eval transform as training)
  3. convert with mcunet's generate_tflite_with_weight (TF1.15 path, known to work with TinyEngine)
  4. evaluate fp32 (PyTorch) and int8 (TFLite interpreter) on the test split, side by side
  5. save a few int8 test vectors (input + expected output) for the on-board comparison
"""
import argparse
import json
import os
import sys

import numpy as np
import tensorflow as tf
import torch

from mcunet.tinynas.nn.networks import ProxylessNASNets
from mcunet.tinynas.tf_codebase.generate_tflite import generate_tflite_with_weight
from train import CLASSES, eval_transform, load_split

# TF 1.15 runs `toco_from_protos` from PATH. Use the wrapper in tools/ with this same Python.
os.environ["TOCO_PYTHON"] = sys.executable
os.environ["PATH"] = os.path.join(os.path.dirname(os.path.abspath(__file__)), "tools") + os.pathsep + os.environ["PATH"]


def confusion_stats(y, pred, k):
    conf = np.zeros((k, k), dtype=np.int64)
    for t, p in zip(y, pred):
        conf[t, p] += 1
    recall = conf.diagonal() / np.maximum(conf.sum(1), 1)
    return {"acc": float(conf.diagonal().sum() / len(y)), "bal_acc": float(recall.mean()),
            "recall": dict(zip(CLASSES, recall.tolist())), "confusion": conf.tolist()}


def fmt(m):
    r = " ".join("{}={:.1f}".format(c[:3], v * 100) for c, v in m["recall"].items())
    return "acc {:.2f} bal {:.2f} [{}]".format(m["acc"] * 100, m["bal_acc"] * 100, r)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--ckpt", required=True)
    ap.add_argument("--data", required=True)
    ap.add_argument("--out", default="", help="output .tflite (default: next to the checkpoint)")
    ap.add_argument("--n-calib", type=int, default=500)
    ap.add_argument("--n-vectors", type=int, default=3, help="test images PER CLASS saved as int8 test vectors")
    ap.add_argument("--seed", type=int, default=0)
    a = ap.parse_args()

    ck = torch.load(a.ckpt, map_location="cpu")
    res = ck["resolution"]
    model = ProxylessNASNets.build_from_config(ck["config"])
    model.load_state_dict(ck["state_dict"])
    model.eval()
    out = a.out or os.path.join(os.path.dirname(a.ckpt), os.path.splitext(os.path.basename(a.ckpt))[0] + "_int8.tflite")
    print("checkpoint", a.ckpt, ck.get("info", {}).get("stage"), "epoch", ck.get("info", {}).get("epoch"),
          "| res", res, "| classes", ck["classes"])

    # ---- calibration set: class-balanced train images, deterministic transform
    x, y = load_split(a.data, "train")
    rng = np.random.RandomState(a.seed)
    per = a.n_calib // len(CLASSES)
    idx = np.concatenate([rng.choice(np.where(y.numpy() == c)[0], per, replace=False) for c in range(len(CLASSES))])
    rng.shuffle(idx)
    calib = [(eval_transform(x[i:i + 1], res), 0) for i in idx]
    del x, y
    # Range anchor: the converter derives the input quantisation from the calibration min/max.
    # One half-black / half-white image pins it to [-1, 1] -> scale 2/255, zero point -1, the same
    # as the stock VWW models, so the firmware's "int8 = pixel - 128" input stays valid.
    anchor = torch.full((1, 3, res, res), -1.0)
    anchor[:, :, res // 2:, :] = 1.0
    calib.insert(0, (anchor, 0))

    generate_tflite_with_weight(model, res, out, calib, n_calibrate_sample=len(calib))
    print("wrote", out, os.path.getsize(out), "bytes")

    # ---- evaluate fp32 vs int8 on the test split
    xt, yt = load_split(a.data, "test")
    it = tf.lite.Interpreter(model_path=out)
    it.allocate_tensors()
    ind, outd = it.get_input_details()[0], it.get_output_details()[0]
    in_s, in_z = ind["quantization"]
    out_s, out_z = outd["quantization"]
    print("int8 input  quant: scale {:.8f} zero_point {}".format(in_s, in_z))
    print("int8 output quant: scale {:.8f} zero_point {}  shape {}".format(out_s, out_z, outd["shape"]))
    if abs(in_s - 2.0 / 255) > 1e-5 or in_z != -1:
        raise SystemExit("input quantisation is not (2/255, -1): the firmware's pixel-128 input would be wrong")

    pred_fp, pred_q, q_inputs, q_outputs = [], [], {}, {}
    rng_v = np.random.RandomState(a.seed)
    yt_np = yt.numpy()
    vec_idx = set()
    for c in range(len(CLASSES)):  # a.n_vectors images PER CLASS, so every class is covered
        cand = np.where(yt_np == c)[0]
        vec_idx.update(rng_v.choice(cand, min(a.n_vectors, len(cand)), replace=False).tolist())
    with torch.no_grad():
        for i in range(0, len(yt), 256):
            pred_fp.append(model(eval_transform(xt[i:i + 256], res)).argmax(1).numpy())
    for i in range(len(yt)):
        xf = eval_transform(xt[i:i + 1], res).permute(0, 2, 3, 1).numpy()  # NHWC float in [-1, 1]
        xq = np.clip(np.round(xf / in_s) + in_z, -128, 127).astype(np.int8)
        it.set_tensor(ind["index"], xq)
        it.invoke()
        oq = it.get_tensor(outd["index"])[0].copy()
        pred_q.append(int(np.argmax(oq)))
        if i in vec_idx:
            q_inputs[i], q_outputs[i] = xq[0], oq
    yt = yt.numpy()
    m_fp = confusion_stats(yt, np.concatenate(pred_fp), len(CLASSES))
    m_q = confusion_stats(yt, np.array(pred_q), len(CLASSES))
    agree = float(np.mean(np.concatenate(pred_fp) == np.array(pred_q)))
    print("TEST fp32 :", fmt(m_fp))
    print("TEST int8 :", fmt(m_q))
    print("fp32/int8 prediction agreement: {:.2f}%".format(agree * 100))
    print("int8 confusion (rows = true, cols = pred):", CLASSES)
    for c, row in zip(CLASSES, m_q["confusion"]):
        print("  {:10s} {}".format(c, row))

    # test vectors: per-class test images + the firmware smoke-test patterns (constant int8 fills)
    lab = np.load(os.path.join(a.data, "test_labels.npz"))
    v_in, v_out, v_lab, v_name = [], [], [], []
    for i in sorted(q_inputs, key=lambda k: (yt[k], k)):
        v_in.append(q_inputs[i]); v_out.append(q_outputs[i]); v_lab.append(int(yt[i]))
        v_name.append("coco_{}_{}".format(int(lab["image_id"][i]), CLASSES[yt[i]]))
    for name, fill in [("midgray", 0), ("black", -128), ("white", 127)]:
        xq = np.full((1, res, res, 3), fill, dtype=np.int8)
        it.set_tensor(ind["index"], xq)
        it.invoke()
        v_in.append(xq[0]); v_out.append(it.get_tensor(outd["index"])[0].copy()); v_lab.append(-1)
        v_name.append("pattern_" + name)
    base = os.path.splitext(out)[0]
    np.savez(base + "_vectors.npz", input=np.stack(v_in), output=np.stack(v_out), label=np.array(v_lab),
             name=np.array(v_name), in_scale=in_s, in_zero=in_z, out_scale=out_s, out_zero=out_z)
    print("test vectors:")
    for n_, o_, l_ in zip(v_name, v_out, v_lab):
        print("  {:28s} label={:2d} expected int8 out={}".format(n_, l_, o_.tolist()))
    with open(base + "_metrics.json", "w") as f:
        json.dump({"tflite": out, "fp32": m_fp, "int8": m_q, "agreement": agree,
                   "input_quant": [in_s, int(in_z)], "output_quant": [out_s, int(out_z)],
                   "classes": CLASSES, "resolution": res}, f, indent=2)
    print("saved", base + "_vectors.npz", "and", base + "_metrics.json")


if __name__ == "__main__":
    main()
