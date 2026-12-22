# 3-class firmware (background / person / dog): build and test

The base is `PersonPresence` from `EnochRichy/TinyEngine@person_presence_vww0` (local commit `298b228`, unmodified).
The model is `multiclass/runs/vww0_3cls_lr01` (COCO test set: int8 accuracy 85.1%, dog recall 65.5%).
It will be replaced by the Stanford Dogs model once that is trained. Only the generated files change (see "Swapping in a new model").

## What changed
| Area | Change |
|---|---|
| `TinyEngine/codegen/` | New `genModel.h/.c` (3 outputs; same memory layout, `PEAK_MEM` 60,800 B). New `model_labels.h` and `test_vectors.h`. |
| `TinyEngine/src/kernels/fp_requantize_op/convolve_1x1_s8_oddch_fpreq.c` | **New kernel.** TinyEngine's code generator calls it for any 1x1 conv with an odd number of output channels (here the 160->3 head), but it was never implemented upstream. Same arithmetic as `convolve_1x1_s8_fpreq`. Added to `file.cmake` and `.vscode/ML_OV7670_GFX.mplab.json`. |
| `app_ml.cpp/.h` | Argmax over `NUM_CLASSES`; per-class EMA + hysteresis (`ML_SWITCH_TO_LOGIT`, in real-logit units); `APP_ML_GetClass()`/`GetLogit()`/`GetDogLogit()`. Image test now uses `test_vectors.h`. Old person/no-person getters kept. |
| `app_usb.c` | Header 16 -> 20 bytes: [8] = class id, [16] = dog logit, [17] = raw class, [18..19] = smoothed margin. Bytes 0..15 are in the same positions. |
| Host scripts | `pp_usb.py` (protocol) and `pp_preprocess.py` (exact port of `rgb565_to_modelinput_vww`), both shared. `Dashboard_via_USB.py` (3 classes), `LiveStream_via_USB.py` (header size), `DatasetCapture_via_USB.py` (rewritten), `evaluate_captures.py` (new). |

Memory (XC32 v5.10, -O1): live build text 515,057 / data 38,723 / bss 63,037 B. The 2-class baseline was 514,135 / 38,723 / 63,000.
The image-test build adds about 148 KB of flash for the test vectors.

## Build (command line, XC32 v5.10)
The committed `.generated` cmake files point at XC32 **v4.60**, which is not installed on this PC. `cmake/ML_OV7670_GFX/local_xc32v510/` is a gitignored copy with the paths changed to v5.10:
```bash
CM=~/.mplab/app-finder/apps/cmake/v4.4.1/cmake-4.4.1-windows-x86_64/bin/cmake.exe
"$CM" --build _build/ML_OV7670_GFX/local_xc32v510 -j 12        # -> out/ML_OV7670_GFX/default.elf/.hex
```
Building from the MPLAB VS Code extension works too. It regenerates `.generated` from `.vscode/ML_OV7670_GFX.mplab.json`, which already lists the new kernel.

Prebuilt images:
- `_build/imagetest_3class.hex` (`ML_USE_TEST_IMAGES 1`)
- `_build/live_3class.hex` (live camera)

## Test levels (run in this order)
**L1, deployment check (no camera).** Flash `imagetest_3class.hex` and watch the UART. For each of the 12 vectors (3 per class plus midgray/black/white) the board prints its output, TFLite's output, EXACT/CLOSE/MISMATCH and the predicted class.
- Pass: `same class as TFLite 12/12` and `mismatch 0`, so the line ends with **DEPLOYMENT OK**.
- Expect CLOSE rather than EXACT. TinyEngine's float requantisation truncates, while TFLite rounds, so small differences are normal.
- `true label x/9`: a wrong class here is the model's error, not a deployment bug. Check the per-vector `pred` against `label`.
- Inference time per vector should be about 72 ms, the same as the 2-class model.

**L2, live camera.** Flash `live_3class.hex` and run `python Dashboard_via_USB.py`.
- Check the badge for a person, a dog (a real dog is best; printed photos work; screens cause moiré and glare) and empty scenes, including cats and stuffed toys.
- The UART also prints `Class: ... raw=... logits=[bg, person, dog] margin ema` for every frame.
- Use the `TEST_PIN` scope trace for timing.

**L3, real-camera dataset.** `python DatasetCapture_via_USB.py` (B / P / D record 200 frames, SPACE stops, ESC quits).
- Frames are saved losslessly with the board's prediction for each, and it prints board accuracy per burst.
- Then, in env B:
  ```bash
  "D:/Edge AI/TinyEngine/.venv-tf115/Scripts/python.exe" evaluate_captures.py --captures dataset_3class \
      --tflite "D:/Edge AI/TinyEngine/multiclass/runs/vww0_3cls_lr01/best_int8.tflite"
  ```
  It reports the PC model's accuracy on the real camera frames and the board's accuracy, and checks how closely the PC and board logits agree.
- Aim for at least 200–500 frames per class, from varied scenes and lighting.

**L4, fine-tune.** Add the captured frames to training (`train.py --extra`), retrain, redeploy.

## Tuning the decision
`ML_SWITCH_TO_LOGIT[]` in `app_ml.cpp` (default `{0.8, 0.4, 0.8}` for background/person/dog) sets how far ahead, in real logits, a class's smoothed logit must be before the decision switches to it.
- Raise the dog value if you see false "dog".
- Lower a value if switching to that class is too slow.
- `ML_EMA_ALPHA_SHIFT` sets the smoothing time constant (2 = alpha 1/4, about 200 ms).

## Swapping in a new model
In `D:/Edge AI/TinyEngine/multiclass`:
1. `export_tflite.py` (env B)
2. `codegen.py` (env A)
3. Copy `codegen_out/codegen/{Include,Source}/*`, `model_labels.h` and `test_vectors.h` into `My_MCC_Config/src/TinyEngine/codegen/{Include,Source}/`.
4. Rebuild.

Nothing else changes as long as the architecture stays vww0 and there are 3 classes.
