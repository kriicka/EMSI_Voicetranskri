@echo off
cd /d "%~dp0"
set PYANNOTE_METRICS_ENABLED=0
.venv\Scripts\python.exe app.py
pause
