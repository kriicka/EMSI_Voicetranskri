@echo off
cd /d "%~dp0"
py -3.13 -m venv .venv
if errorlevel 1 goto fail
.venv\Scripts\python.exe -m pip install --upgrade pip
if errorlevel 1 goto fail
.venv\Scripts\python.exe -m pip install torch torchaudio torchcodec --index-url https://download.pytorch.org/whl/cpu
if errorlevel 1 goto fail
.venv\Scripts\python.exe -m pip install faster-whisper "av==15.1.0" "pyannote.audio>=4,<5" python-docx reportlab
if errorlevel 1 goto fail
.venv\Scripts\python.exe -m pip check
if errorlevel 1 goto fail
echo Installation klar.
pause
exit /b 0
:fail
echo Installationen misslyckades.
pause
exit /b 1
