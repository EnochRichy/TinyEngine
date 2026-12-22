# SAME54 vww0: 3-class model (background / person / dog)

Model: `multiclass/runs/vww0_3cls_lr01` (MCUNet-VWW0 fine-tuned, int8).
PC TFLite int8 test accuracy on COCO val2017 is 85.1% (bg 83.5%, person 87.6%, dog 65.5%).

## Prebuilt images (`_build/hex/`)

| File | What it does | Flash text | RAM bss |
|---|---|---|---|
| `e54_live_3class.hex` | camera -> inference loop, prints one `Class:` line per frame | 452 KB | 100 KB |
| `e54_imagetest_3class.hex` | no camera; runs the TFLite reference vectors once and prints a verdict | 600 KB | 100 KB |

`out/SAME54_OV7670/default.hex` is the live build too.

## Step 1: deployment check (image test)

Flash `e54_imagetest_3class.hex` and open the EDBG virtual COM port (same baud as before).
You should see 3 `smoke[...]` lines, then one `vec[...]` line per test vector, then:

```
---- result: exact X, close Y, mismatch 0 of N | same class as TFLite N/N | true label a/b | DEPLOYMENT OK ----
```

- `CLOSE` is expected. TinyEngine's fpreq kernels truncate when requantising, TFLite rounds, so logits can differ by a few int8 units.
- A `MISMATCH` or `DIFF` points to a deployment error (weights, kernel, memory).
- A `WRONG` in the label column is a model error on that image, not a deployment error.
- The `us` column gives the inference time at 120 MHz.

## Step 2: live camera

Flash `e54_live_3class.hex`. Each frame prints:

```
Class: person     raw=person     logits=[bg  -30, person   41, dog  -12]  margin=53  ema=48  inf_us=...
```

- `raw` is the argmax of that frame.
- `Class` is the debounced decision: a per-class EMA plus hysteresis.
- Tune `ML_SWITCH_TO_LOGIT[]` and `ML_EMA_ALPHA_SHIFT` in `src/app_ml.cpp`.

## Build switches

- `src/app_ml.h` `ML_USE_TEST_IMAGES` (0/1): the image test.
- `src/main.c` `MAIN_STANDBY_POWER_TEST` (0/1): 1 restores the standby power measurement that was in `main.c` before.
- `src/app.h` `USB_STREAM_ENABLED`: the USB frame stream. The header is now 20 bytes:
  - [8] class id;
  - [16] dog logit;
  - [17] raw class;
  - [18..19] int16 margin EMA;
  - bytes 0-15 keep their old positions.

  `tools/receive_frame.py` is updated for it. The PIC32 PersonPresence host scripts (`pp_usb.py`, Dashboard, DatasetCapture) use the same VID/PID and header, so they work with this board too.

## What changed vs the 2-class project

- New codegen: `src/TinyEngine/codegen/{Include,Source}/genModel.*`, plus `model_labels.h` and `test_vectors.h`.
- New kernel: `src/TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_oddch_fpreq.c`.
  - TinyEngine codegen emits it for a 1x1 conv with an odd output-channel count (the 3-class head), but upstream never implemented it.
  - It is registered in `cmake/SAME54_OV7670/default/user.cmake` and declared in `include/fp_requantize_op.h`.
- Rewritten for 3 classes: `src/app_ml.cpp` and `src/app_ml.h`. The old `GetPersonPresent`, `GetPersonLogit` and `GetNoPersonLogit` accessors are kept.
