@echo off
cd /d "%~dp0"
py -3.13 -m venv .venv
if errorlevel 1 py -3.12 -m venv .venv
if errorlevel 1 goto fail
.venv\Scripts\python.exe -m pip install --upgrade pip
if errorlevel 1 goto fail
.venv\Scripts\python.exe -m pip install torch torchaudio torchcodec --index-url https://download.pytorch.org/whl/cpu
if errorlevel 1 goto fail
.venv\Scripts\python.exe -m pip install -r requirements.txt
if errorlevel 1 goto fail
echo Installation klar.
pause
exit /b 0
:fail
echo Installationen misslyckades. Kontrollera felmeddelandet ovan.
pause
exit /b 1
