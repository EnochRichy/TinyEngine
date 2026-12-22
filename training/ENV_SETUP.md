# Environment setup (Windows laptop)

Two virtual envs, both under `D:\Edge AI\TinyEngine`, created with `uv`.

| Env | Python | Purpose | Key packages |
|---|---|---|---|
| `.venv` (env A) | 3.12 (uv) | dataset build, training, TinyEngine codegen | torch 2.16 CPU, torchvision 0.29 CPU, **numpy 1.26.4 (<2)**, torchprofile, pycocotools, matplotlib, flatbuffers, tqdm, pillow |
| `.venv-tf115` (env B) | 3.7.9 (python.org, installed to `C:\Users\I41645\.pythons\py37`) | PyTorch -> int8 TFLite export, int8 eval | tensorflow 1.15.5, numpy 1.18.5, protobuf 3.20.3, torch 1.13.1 CPU, torchvision 0.14.1 CPU |

`mcunet` is put on the import path of both envs with a `mcunet_repo.pth` file in each env's `site-packages`.
That file points to the original clone. Setting `PYTHONPATH` to `tinysrc/mcunet` uses this repo's copy instead.
We don't `pip install -e mcunet`: its `setup.py` builds a version string (`0.1.1_<timestamp>`) that modern setuptools rejects.

## Running things

```bash
# env A: training / codegen (TinyEngine via PYTHONPATH, same as its own tests)
PYTHONPATH="D:/TinyEngine_unified/tinysrc" "D:/Edge AI/TinyEngine/.venv/Scripts/python.exe" script.py

# env B: TFLite export (export_tflite.py puts tools/ on PATH itself)
PYTHONPATH="D:/TinyEngine_unified/tinysrc/mcunet" "D:/Edge AI/TinyEngine/.venv-tf115/Scripts/python.exe" export_tflite.py --ckpt <best.pth> --data <dataset>
```

## Problems found during setup
1. **uv no longer ships Python 3.7**, so the official 3.7.9 installer was used (MD5 verified), installed per user with no PATH changes.
2. **TinyEngine codegen crashes under NumPy 2** (`OverflowError ... out of bounds for int8`) -> env A pins `numpy<2`.
3. **TinyEngine bias-folding bug (all NumPy versions):** `CodeGenerator._parseoffsetBias` computes `bias + sum(w) * input_offset` in int32 and it **wraps around** instead of saturating.
   For stock `mcunet-vww0`, 7 channels get a sign-flipped bias (`offsetBias1[8,10]`, 5 entries of `offsetBias37`).
   Our codegen wrapper monkey-patches this to compute in int64 and then clip. The repo is not edited.
   The existing PIC32CZ VWW0 firmware was probably generated with the bug.
4. **TF 1.15 converter on Windows** shells out to `toco_from_protos`. uv's `.exe` shim for it fails ("Non-UTF-8 code ... toco_from_protos.exe").
   Fix: `tools/toco_from_protos.cmd` runs `python -m tensorflow_core.lite.toco.python.toco_from_protos`. `export_tflite.py` puts that folder first on PATH.

## Smoke test results (2026-12-21)
- env A: `mcunet-vww0` pretrained loads, 64x64, output `[1,2]`. TinyEngine codegen on the stock tflite gives a peak memory of 57,344 B.
- env B: pretrained vww0 re-exported to int8 tflite. Input quantisation is `(0.007843, -1)`, the same as the stock model, so the firmware's `pixel-128` input is unchanged. TinyEngine codegen accepts it, with the same 57,344 B peak memory.
- Smoke scripts: `smoke/` on the `archive/training-3class` branch.
