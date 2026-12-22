"""USB stream protocol shared by the host scripts (Dashboard, LiveStream, DatasetCapture).

Each frame = FRAME_HEADER_SIZE-byte header + raw 160x120 RGB565 payload (38400 bytes).
Header layout (little-endian), must mirror My_MCC_Config/src/app_usb.c:
  [0..3]   marker AA 55 AA 55
  [4..7]   frame counter (u32)
  [8]      debounced class id (0 = background, 1 = person, 2 = dog)
  [9]      person logit (int8)
  [10]     background logit (int8)
  [11]     inference counter (u8, wraps at 256)
  [12..15] last invoke() duration in microseconds (u32)
  [16]     dog logit (int8)
  [17]     raw (unsmoothed) argmax class id
  [18..19] smoothed margin of the debounced class, int8 units (int16)
"""
import struct

import usb.backend.libusb1
import usb.core
import usb.util

VID = 0x04D8
PID = 0x0053
EP_IN = 0x81
PKT = 512

FRAME_WIDTH = 160
FRAME_HEIGHT = 120
FRAME_BPP = 2
FRAME_PAYLOAD_SIZE = FRAME_WIDTH * FRAME_HEIGHT * FRAME_BPP  # 38400
FRAME_HEADER_SIZE = 20
MARKER = bytes([0xAA, 0x55, 0xAA, 0x55])

CLASS_NAMES = ["background", "person", "dog"]


def open_device(libusb_dll="./libusb-1.0.dll"):
    backend = usb.backend.libusb1.get_backend(find_library=lambda _: libusb_dll)
    dev = usb.core.find(idVendor=VID, idProduct=PID, backend=backend)
    if dev is None:
        raise RuntimeError(f"USB device {VID:04x}:{PID:04x} not found")
    dev.set_configuration()
    return dev


def parse_header(hdr: bytes):
    (frame_id, cls, p_logit, bg_logit, inf_count, inf_us,
     dog_logit, raw_cls, margin_ema) = struct.unpack("<IBbbBIbBh", hdr[4:20])
    logits = [int(bg_logit), int(p_logit), int(dog_logit)]
    return {
        "frame_id": frame_id,
        "class": int(cls),
        "class_name": CLASS_NAMES[cls] if cls < len(CLASS_NAMES) else f"?{cls}",
        "raw_class": int(raw_cls),
        "logits": logits,  # [background, person, dog], int8
        "margin_ema": int(margin_ema),
        "inference_us": int(inf_us),
        "inference_count": int(inf_count),
        # kept for scripts written against the 2-class header
        "person": cls == 1,
        "person_logit": int(p_logit),
        "noperson_logit": int(bg_logit),
    }


def read_frame(dev, leftover: bytearray):
    """Return (header_dict, payload_bytes, new_leftover); (None, None, b'') on a mid-frame timeout."""
    buf = leftover
    while True:
        pos = buf.find(MARKER)
        if pos != -1 and len(buf) - pos >= FRAME_HEADER_SIZE:
            meta = parse_header(bytes(buf[pos:pos + FRAME_HEADER_SIZE]))
            payload = bytearray(buf[pos + FRAME_HEADER_SIZE:])
            break
        if len(buf) > 3:
            del buf[:-3]
        try:
            buf.extend(bytes(dev.read(EP_IN, PKT, timeout=1000)))
        except usb.core.USBTimeoutError:
            print("Timeout waiting for header, resyncing...")
            continue

    while len(payload) < FRAME_PAYLOAD_SIZE:
        try:
            payload.extend(bytes(dev.read(EP_IN, PKT, timeout=1000)))
        except usb.core.USBTimeoutError:
            print("Timeout mid-frame, resyncing...")
            return None, None, bytearray()

    return meta, bytes(payload[:FRAME_PAYLOAD_SIZE]), bytearray(payload[FRAME_PAYLOAD_SIZE:])
