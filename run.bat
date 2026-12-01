@echo off
setlocal
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (
  echo Creating Python virtual environment...
  py -m venv .venv
  if errorlevel 1 (
    echo Could not create virtual environment. Check that Python is installed.
    pause
    exit /b 1
  )
)
call ".venv\Scripts\activate.bat"
echo Installing required packages...
python -m pip install -r requirements.txt
if errorlevel 1 (
  echo Dependency installation failed. Check your internet connection and requirements.txt.
  pause
  exit /b 1
)
echo Starting GODDESS E-Commerce...
python app.py
pause
