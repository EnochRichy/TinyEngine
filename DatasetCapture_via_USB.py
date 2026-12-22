"""Capture labelled OV7670 frames from the board, with the board's own prediction for each.

Shows the live camera with the board's current decision. Press a key to record a burst:
  B = background   P = person   D = dog   SPACE = stop the burst   ESC = quit

Each recorded frame is saved losslessly as the raw 160x120 camera image:
  <out>/<class>/<session>_<n>.png   RGB888 from RGB565 with high-bit replication
                                    (exactly invertible to the RGB565 the board used)
and one row is appended to <out>/captures.csv:
  file, label, board_class, board_raw_class, logit_bg, logit_person, logit_dog, margin_ema, frame_id

The CSV alone gives on-device accuracy (label vs board_class). evaluate_captures.py then reruns
the same frames through the .tflite on the PC, using the firmware's exact preprocessing.

Usage:  python DatasetCapture_via_USB.py [--out dataset_3class] [--frames 200] [--every 3]
"""
import argparse
import csv
import os
import time

import cv2

from pp_preprocess import rgb565_unpack
from pp_usb import CLASS_NAMES, open_device, read_frame

KEYS = {ord("b"): "background", ord("p"): "person", ord("d"): "dog"}
COLOURS = {"background": (60, 60, 220), "person": (60, 200, 60), "dog": (40, 200, 230)}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default="dataset_3class")
    ap.add_argument("--frames", type=int, default=200, help="frames per burst")
    ap.add_argument("--every", type=int, default=3,
                    help="save every Nth streamed frame (more variety, fewer near-duplicates)")
    a = ap.parse_args()

    for c in CLASS_NAMES:
        os.makedirs(os.path.join(a.out, c), exist_ok=True)
    csv_path = os.path.join(a.out, "captures.csv")
    new_csv = not os.path.exists(csv_path)
    fcsv = open(csv_path, "a", newline="")
    wr = csv.writer(fcsv)
    if new_csv:
        wr.writerow(["file", "label", "board_class", "board_raw_class", "logit_bg", "logit_person",
                     "logit_dog", "margin_ema", "frame_id"])

    session = time.strftime("%Y%m%d_%H%M%S")
    dev = open_device()
    print("USB camera connected.  B = background  P = person  D = dog  SPACE = stop  ESC = quit")
    print(f"Each burst saves {a.frames} frames (every {a.every}th) to {a.out}/<class>/\n")

    leftover = bytearray()
    label, saved, seen = None, 0, 0
    counts = {c: len(os.listdir(os.path.join(a.out, c))) for c in CLASS_NAMES}
    correct = {c: [0, 0] for c in CLASS_NAMES}

    while True:
        meta, payload, leftover = read_frame(dev, leftover)
        if payload is None:
            continue
        rgb = rgb565_unpack(payload)

        if label is not None:
            seen += 1
            if seen % a.every == 0:
                name = f"{session}_{counts[label]:05d}.png"
                cv2.imwrite(os.path.join(a.out, label, name), cv2.cvtColor(rgb, cv2.COLOR_RGB2BGR))
                bg, p, d = meta["logits"]
                wr.writerow([f"{label}/{name}", label, meta["class_name"], CLASS_NAMES[meta["raw_class"]],
                             bg, p, d, meta["margin_ema"], meta["frame_id"]])
                counts[label] += 1
                saved += 1
                correct[label][0] += int(meta["class_name"] == label)
                correct[label][1] += 1
                if saved >= a.frames:
                    fcsv.flush()
                    ok, n = correct[label]
                    print(f" >>> saved {saved} '{label}' frames (total {counts[label]}). "
                          f"Board was right on {ok}/{n} = {100 * ok / max(n, 1):.0f}% of this burst")
                    label = None

        # ---- display: 3x video + board decision + recording state ----
        view = cv2.resize(cv2.cvtColor(rgb, cv2.COLOR_RGB2BGR), (480, 360), interpolation=cv2.INTER_NEAREST)
        cname = meta["class_name"]
        cv2.rectangle(view, (0, 0), (480, 28), COLOURS.get(cname, (128, 128, 128)), -1)
        bg, p, d = meta["logits"]
        cv2.putText(view, f"board: {cname.upper()}   bg {bg:+d}  p {p:+d}  dog {d:+d}", (8, 20),
                    cv2.FONT_HERSHEY_SIMPLEX, 0.55, (15, 15, 15), 2, cv2.LINE_AA)
        status = (f"REC {label}: {saved}/{a.frames}" if label else
                  "B/P/D = record   " + "  ".join(f"{c[:3]} {counts[c]}" for c in CLASS_NAMES))
        cv2.putText(view, status, (8, 350), cv2.FONT_HERSHEY_SIMPLEX, 0.5,
                    (0, 0, 255) if label else (230, 230, 230), 1, cv2.LINE_AA)
        cv2.imshow("DatasetCapture (3-class)", view)

        key = cv2.waitKey(1) & 0xFF
        if key == 27:
            break
        if key == ord(" ") and label:
            print(f" >>> stopped '{label}' burst after {saved} frames")
            label = None
        if key in KEYS and label is None:
            label, saved, seen = KEYS[key], 0, 0
            print(f" >>> recording {a.frames} frames as '{label}'...")

    fcsv.close()
    cv2.destroyAllWindows()
    print("\nboard accuracy on frames captured this session:")
    for c in CLASS_NAMES:
        ok, n = correct[c]
        if n:
            print(f"  {c:10s} {ok}/{n} = {100 * ok / n:.1f}%")


if __name__ == "__main__":
    main()
