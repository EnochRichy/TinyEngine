"""
PersonPresence ML inference dashboard (3-class: background / person / dog).

Reads the USB stream from My_MCC_Config (20-byte header + 38400-byte RGB565
payload, see pp_usb.py) and renders a single OpenCV window with:
  - upscaled live video
  - large BACKGROUND / PERSON / DOG decision badge, logits and margin
  - live metrics: stream FPS, inference time, inference FPS, frame counter
  - static model info
"""

import time

import cv2
import numpy as np

from pp_usb import (FRAME_HEIGHT, FRAME_WIDTH, CLASS_NAMES, open_device,
                    read_frame)


# ---- Static model metadata (shown in the panel; edit if you redeploy) ----
MODEL_INFO = {
    "Model":   "MCUNet-VWW0 (3-class)",
    "Task":    "background/person/dog",
    "Input":   "64x64x3 (HWC int8)",
    "Output":  "3 logits (bg, person, dog)",
    "Params":  "~0.37 M",
    "MACs":    "~6 M",
    "Quant":   "int8 (per-channel)",
    "Engine":  "TinyEngine (codegen)",
}

# ---- Display sizing ----
# 320x240 = exact 2x of the 160x120 sensor frame. Integer scaling avoids the
# cubic-interpolation softness that 3x (480x360) introduced and shrinks the
# pixel-noise pattern that was visible at the larger size.
VIDEO_W, VIDEO_H = 320, 240
PANEL_W = 260
WINDOW_TITLE = "PersonPresence inference dashboard"

def rgb565_to_bgr(payload: bytes) -> np.ndarray:
    arr = np.frombuffer(payload, dtype=np.uint8).reshape(
        (FRAME_HEIGHT, FRAME_WIDTH, 2)
    )
    return cv2.cvtColor(arr, cv2.COLOR_BGR5652BGR)


# ---------------------------------------------------------------------------
# Rendering
# ---------------------------------------------------------------------------

FONT = cv2.FONT_HERSHEY_SIMPLEX

# BGR colours
COL_BG       = (24, 24, 24)
COL_PANEL    = (40, 40, 40)
COL_TEXT     = (220, 220, 220)
COL_DIM      = (150, 150, 150)
COL_PERSON   = (60, 200, 60)
COL_NOPERSON = (60, 60, 220)
COL_DOG      = (40, 200, 230)
CLASS_COLOURS = [COL_NOPERSON, COL_PERSON, COL_DOG]   # background, person, dog
COL_ACCENT   = (200, 160, 60)


def draw_text(img, text, org, scale=0.5, colour=COL_TEXT, thickness=1):
    cv2.putText(img, text, org, FONT, scale, colour, thickness, cv2.LINE_AA)


def render_panel(meta, stream_fps, inference_fps):
    panel = np.full((VIDEO_H, PANEL_W, 3), COL_PANEL, dtype=np.uint8)

    # ---- Decision badge ----
    cls = meta["class"]
    badge_colour = CLASS_COLOURS[cls] if cls < len(CLASS_COLOURS) else COL_DIM
    label = meta["class_name"].upper()
    cv2.rectangle(panel, (8, 6), (PANEL_W - 8, 44), badge_colour, -1)
    (tw, th), _ = cv2.getTextSize(label, FONT, 0.7, 2)
    draw_text(panel, label,
              ((PANEL_W - tw) // 2, 6 + (38 + th) // 2),
              scale=0.7, colour=(15, 15, 15), thickness=2)

    bg, p, d = meta["logits"]
    raw = CLASS_NAMES[meta["raw_class"]] if meta["raw_class"] < len(CLASS_NAMES) else "?"
    draw_text(panel, f"bg={bg:+d} p={p:+d} dog={d:+d}", (10, 58), 0.38, COL_DIM)
    draw_text(panel, f"raw={raw}  ema margin {meta['margin_ema']:+d}", (10, 72), 0.38, COL_DIM)

    # ---- Live metrics ----
    y = 90
    draw_text(panel, "LIVE", (10, y), 0.4, COL_ACCENT, 1); y += 16
    inf_ms = meta["inference_us"] / 1000.0
    rows = [
        ("Stream FPS",    f"{stream_fps:6.1f}"),
        ("Inference",     f"{inf_ms:6.2f} ms"),
        ("Inference FPS", f"{inference_fps:6.1f}" if inference_fps else "  ---  "),
        ("Frame ID",      f"{meta['frame_id']}"),
    ]
    for row_label, value in rows:
        draw_text(panel, row_label, (12, y), 0.38, COL_TEXT)
        draw_text(panel, value,     (PANEL_W - 90, y), 0.38, COL_TEXT)
        y += 14

    # ---- Model info ----
    y += 4
    draw_text(panel, "MODEL", (10, y), 0.4, COL_ACCENT, 1); y += 16
    for info_label, value in MODEL_INFO.items():
        draw_text(panel, info_label, (12, y), 0.34, COL_DIM)
        draw_text(panel, value,      (PANEL_W - 165, y), 0.34, COL_TEXT)
        y += 12

    return panel


def enhance_video(video_bgr):
    """Denoise and mildly sharpen the raw 160x120 BGR frame before upscaling.

    Bilateral filter removes the speckle noise that's visible as colored
    flecks across flat areas while preserving edges (a Gaussian blur would
    soften the subject). The unsharp mask afterwards puts a small amount of
    edge contrast back so the upscaled image doesn't look mushy.
    """
    denoised = cv2.bilateralFilter(video_bgr, d=5, sigmaColor=40, sigmaSpace=7)
    blur = cv2.GaussianBlur(denoised, (0, 0), sigmaX=1.0)
    sharp = cv2.addWeighted(denoised, 1.4, blur, -0.4, 0)
    return sharp


def compose_dashboard(video_bgr, panel):
    canvas = np.full((VIDEO_H, VIDEO_W + PANEL_W, 3), COL_BG, dtype=np.uint8)
    enhanced = enhance_video(video_bgr)
    # INTER_LANCZOS4 + integer 2x upscale gives the cleanest result for a
    # 160x120 source — no half-pixel resampling, sharper edges than CUBIC.
    canvas[:, :VIDEO_W] = cv2.resize(
        enhanced, (VIDEO_W, VIDEO_H), interpolation=cv2.INTER_LANCZOS4
    )
    canvas[:, VIDEO_W:] = panel

    return canvas


# ---------------------------------------------------------------------------
# Main loop
# ---------------------------------------------------------------------------

def main():
    dev = open_device()
    print("USB device connected. ESC to quit.")
    cv2.namedWindow(WINDOW_TITLE, cv2.WINDOW_AUTOSIZE)

    leftover = bytearray()

    # FPS / inference-rate timekeeping
    t_window = time.time()
    frames_this_window = 0
    stream_fps = 0.0
    last_infer_count = None
    distinct_inferences_this_window = 0
    inference_fps = 0.0

    while True:
        meta, payload, leftover = read_frame(dev, leftover)
        if payload is None:
            continue

        frames_this_window += 1
        cur_count = meta["inference_count"]
        if last_infer_count is None:
            last_infer_count = cur_count
        else:
            # u8 wraps at 256; subtract mod 256 to count increments correctly
            distinct_inferences_this_window += (cur_count - last_infer_count) & 0xFF
            last_infer_count = cur_count

        # Refresh per-second metrics
        now = time.time()
        elapsed = now - t_window
        if elapsed >= 1.0:
            stream_fps = frames_this_window / elapsed
            inference_fps = distinct_inferences_this_window / elapsed
            frames_this_window = 0
            distinct_inferences_this_window = 0
            t_window = now

        video_bgr = rgb565_to_bgr(payload)
        panel = render_panel(meta, stream_fps, inference_fps)
        canvas = compose_dashboard(video_bgr, panel)
        cv2.imshow(WINDOW_TITLE, canvas)

        if cv2.waitKey(1) & 0xFF == 27:
            break

    cv2.destroyAllWindows()


if __name__ == "__main__":
    main()
