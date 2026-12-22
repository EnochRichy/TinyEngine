@echo off
"%~dp0..\..\.venv-tf115\Scripts\python.exe" -m tensorflow_core.lite.toco.python.toco_from_protos %*
