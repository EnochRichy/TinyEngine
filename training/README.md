# Multiclass VWW: background / person / dog on MCUNet + TinyEngine

Fine-tunes `mcunet-vww0` (64x64, 0.37M params) from 2 classes to 3 and deploys it with TinyEngine.
Environment setup and the problems found while setting it up are in [ENV_SETUP.md](ENV_SETUP.md).

The datasets and Python environments are not in this repo. The paths below are the ones on the
original PC; change them to match yours. Run everything from the `training/` folder in Git Bash.

```bash
REPO="D:/TinyEngine_unified"
export PYTHONPATH="$REPO/tinysrc/mcunet"                      # mcunet from this repo
A="D:/Edge AI/TinyEngine/.venv/Scripts/python.exe"          # env A: py3.12
B="D:/Edge AI/TinyEngine/.venv-tf115/Scripts/python.exe"    # env B: py3.7 + TF1.15
COCO="D:/Edge AI/datasets/coco2017"; DS="D:/Edge AI/datasets/vww3_96"

# 1. dataset (COCO 2017 -> 96x96 uint8 arrays)
"$A" build_dataset.py select --coco "$COCO" --out "$DS"     # label + split -> selection.json
"$A" build_dataset.py fetch  --coco "$COCO" --out "$DS"     # download only the selected JPEGs (resumable)
"$A" build_dataset.py build  --coco "$COCO" --out "$DS"     # -> {train,val,test}_images.npy, preview_*.jpg

# 2. train (CPU ~300 img/s; uses CUDA automatically if present)
"$A" train.py --data "$DS" --out runs/vww0_3cls

# 3. int8 TFLite export + fp32-vs-int8 check
"$B" export_tflite.py --ckpt runs/vww0_3cls/best.pth --data "$DS"

# 4. TinyEngine C code (with the bias-overflow fix) + labels + test vectors
PYTHONPATH="$REPO/tinysrc" "$A" codegen.py --tflite runs/vww0_3cls/best_int8.tflite
```

## Outputs, in `runs/<name>/`
| File | What it is |
|---|---|
| `best.pth`, `net_config.json` | checkpoint with the best balanced accuracy on val |
| `log.jsonl`, `test_metrics.json` | per-epoch metrics; final fp32 metrics on COCO val2017 |
| `best_int8.tflite`, `best_int8_metrics.json` | int8 model; fp32 and int8 accuracy, quantisation params |
| `codegen_out/codegen/{Include,Source}` | TinyEngine sources to copy into the firmware |
| `codegen_out/model_labels.h` | `NUM_CLASSES`, `CLASS_NAMES`, output scale and zero point |
| `codegen_out/test_vectors.h` | int8 inputs and expected int8 outputs, for an on-board bit-exact check |

## Firmware changes (PIC32CZ project)
- Replace the generated TinyEngine sources with `codegen_out/codegen/*`.
- `OUTPUT_CH 2` -> `NUM_CLASSES` (3). Replace `out[0] > out[1]` with argmax over the 3 outputs and display `CLASS_NAMES[k]`.
- The input is unchanged: int8 = pixel - 128, and the model input quantisation is checked to be (2/255, -1) at export.
- Bit-exact check: feed `TEST_INPUTS[i]` into `getInput()`, call `invoke()`, and compare the output with `TEST_EXPECTED[i]`.
- Recommended: margin threshold plus majority vote over about 5 frames, to stop the label flickering.
