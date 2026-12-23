@echo off
setlocal
cd /d "%~dp0"

echo [KORO] Checking Python environment...
if not exist ".venv\Scripts\python.exe" (
    echo [KORO] Creating virtual environment...
    py -3 -m venv .venv
    if errorlevel 1 (
        echo ERROR: Could not create virtual environment.
        echo Install Python 3.10+ and enable the Python launcher.
        pause
        exit /b 1
    )
)

echo [KORO] Installing/checking required packages...
".venv\Scripts\python.exe" -m pip install --upgrade pip
if errorlevel 1 goto pip_error
".venv\Scripts\python.exe" -m pip install -r requirements.txt
if errorlevel 1 goto pip_error

echo [KORO] Starting KORO IDE...
".venv\Scripts\python.exe" main.py
if errorlevel 1 (
    echo.
    echo KORO IDE exited with an error. Read the message above.
    pause
)
exit /b 0

:pip_error
echo.
echo ERROR: Python packages could not be installed.
echo Check your internet connection and try again.
pause
exit /b 1
