"""Host-side copies of the firmware's image preprocessing (NumPy only).

model_input_from_rgb565() ports rgb565_to_modelinput_vww() (My_MCC_Config/src/app_cam.c)
with the same integer arithmetic, so a frame captured over USB gives the same int8 tensor the
board fed to the model:
  - RGB565 little-endian, unpacked with high-bit replication (r5<<3 | r5>>2, ...)
  - Q8 bilinear squash 160x120 -> 64x64, sample point = n * (SRC << 8) / DST (top-left aligned)
  - horizontal blend to Q8, vertical blend, >> 16, then int8 = value - 128
"""
import numpy as np

SRC_W, SRC_H = 160, 120
MODEL_W = MODEL_H = 64


def rgb565_unpack(raw: bytes, w=SRC_W, h=SRC_H):
    """Raw little-endian RGB565 bytes -> (H, W, 3) uint8 RGB, high-bit replication like the firmware."""
    px = np.frombuffer(raw, dtype="<u2").reshape(h, w).astype(np.uint16)
    r5 = (px >> 11) & 0x1F
    g6 = (px >> 5) & 0x3F
    b5 = px & 0x1F
    r = (r5 << 3) | (r5 >> 2)
    g = (g6 << 2) | (g6 >> 4)
    b = (b5 << 3) | (b5 >> 2)
    return np.stack([r, g, b], axis=-1).astype(np.uint8)


def rgb888_to_rgb565_bytes(rgb: np.ndarray) -> bytes:
    """Inverse of rgb565_unpack (exact for images produced by it)."""
    rgb = rgb.astype(np.uint16)
    px = ((rgb[..., 0] >> 3) << 11) | ((rgb[..., 1] >> 2) << 5) | (rgb[..., 2] >> 3)
    return px.astype("<u2").tobytes()


def _axis(dst, src):
    s_q8 = np.arange(dst, dtype=np.int64) * ((src << 8) // dst)
    i0 = s_q8 >> 8
    f = s_q8 & 0xFF
    i1 = np.minimum(i0 + 1, src - 1)
    return i0, i1, f


def model_input_from_rgb888(rgb: np.ndarray, dst_w=MODEL_W, dst_h=MODEL_H) -> np.ndarray:
    """(H, W, 3) uint8 RGB -> (dst_h, dst_w, 3) int8 model input, same arithmetic as the firmware."""
    h, w = rgb.shape[:2]
    x0, x1, fx = _axis(dst_w, w)
    y0, y1, fy = _axis(dst_h, h)
    img = rgb.astype(np.int64)
    wx0, wx1 = (256 - fx)[None, :, None], fx[None, :, None]
    top = img[y0][:, x0] * wx0 + img[y0][:, x1] * wx1
    bot = img[y1][:, x0] * wx0 + img[y1][:, x1] * wx1
    wy0, wy1 = (256 - fy)[:, None, None], fy[:, None, None]
    val = (top * wy0 + bot * wy1) >> 16
    return (val - 128).astype(np.int8)


def model_input_from_rgb565(raw: bytes) -> np.ndarray:
    return model_input_from_rgb888(rgb565_unpack(raw))
