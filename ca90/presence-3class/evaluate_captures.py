"""Evaluate captured OV7670 frames on the PC with the deployed .tflite.

Reads <captures>/captures.csv (from DatasetCapture_via_USB.py), rebuilds the model input of
every frame with the firmware's exact preprocessing (pp_preprocess.py), runs the int8 TFLite
model, and reports:
  - accuracy per class on real camera frames (PC model vs the label you recorded)
  - the board's on-device accuracy (board_class column vs label)
  - PC vs board logit agreement. A large gap means the deployment or preprocessing differ;
    small differences are expected from TinyEngine's float requantisation.

Run in env B (TF 1.15), no board needed:
  "D:/Edge AI/TinyEngine/.venv-tf115/Scripts/python.exe" evaluate_captures.py \
      --captures dataset_3class --tflite "D:/Edge AI/TinyEngine/multiclass/runs/vww0_3cls_lr01/best_int8.tflite"
"""
import argparse
import csv
import os

import numpy as np
import tensorflow as tf
from PIL import Image

from pp_preprocess import model_input_from_rgb888

CLASSES = ["background", "person", "dog"]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--captures", default="dataset_3class")
    ap.add_argument("--tflite", required=True)
    a = ap.parse_args()

    it = tf.lite.Interpreter(model_path=a.tflite)
    it.allocate_tensors()
    ind, outd = it.get_input_details()[0], it.get_output_details()[0]

    rows = list(csv.DictReader(open(os.path.join(a.captures, "captures.csv"))))
    k = len(CLASSES)
    conf_pc = np.zeros((k, k), dtype=int)
    conf_board = np.zeros((k, k), dtype=int)
    diffs, agree = [], 0
    for r in rows:
        rgb = np.asarray(Image.open(os.path.join(a.captures, r["file"])).convert("RGB"))
        x = model_input_from_rgb888(rgb)[None]
        it.set_tensor(ind["index"], x)
        it.invoke()
        out = it.get_tensor(outd["index"])[0].astype(int)
        t = CLASSES.index(r["label"])
        p_pc = int(np.argmax(out))
        conf_pc[t, p_pc] += 1
        conf_board[t, CLASSES.index(r["board_class"])] += 1
        # board logits belong to the previous inference (they lag the pixels by one cycle),
        # so this is a loose comparison; it catches gross mismatches, not exactness
        board = np.array([int(r["logit_bg"]), int(r["logit_person"]), int(r["logit_dog"])])
        diffs.append(np.abs(out - board).max())
        agree += int(p_pc == int(np.argmax(board)))

    def report(name, conf):
        rec = conf.diagonal() / np.maximum(conf.sum(1), 1)
        acc = conf.diagonal().sum() / max(conf.sum(), 1)
        print(f"{name}: acc {acc * 100:.1f}%  balanced {rec[conf.sum(1) > 0].mean() * 100:.1f}%  "
              + "  ".join(f"{c}={rec[i] * 100:.1f}% (n={conf[i].sum()})" for i, c in enumerate(CLASSES)))
        for c, row in zip(CLASSES, conf):
            print(f"    {c:10s} {row.tolist()}")

    print(f"{len(rows)} captured frames, model {a.tflite}")
    report("PC  (tflite, firmware preprocessing)", conf_pc)
    report("Board (debounced decision)          ", conf_board)
    d = np.array(diffs)
    print(f"PC vs board raw logits: median max|diff| {np.median(d):.0f}, 95th pct {np.percentile(d, 95):.0f}; "
          f"same argmax {agree}/{len(rows)}  (board logits lag the frame by one inference)")


if __name__ == "__main__":
    main()
