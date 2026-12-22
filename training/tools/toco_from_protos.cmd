@echo off
rem export_tflite.py sets TOCO_PYTHON to the Python it runs with.
"%TOCO_PYTHON%" -m tensorflow_core.lite.toco.python.toco_from_protos %*
