@echo off
setlocal
cd /d "%~dp0"

echo [KORO] Checking Python...
where py >nul 2>nul
if errorlevel 1 (
    echo Python launcher not found. Install Python 3.10+ first.
    pause
    exit /b 1
)

if not exist ".venv\Scripts\python.exe" (
    py -3 -m venv .venv
    if errorlevel 1 goto failed
)

".venv\Scripts\python.exe" -m pip install --upgrade pip
if errorlevel 1 goto failed
".venv\Scripts\python.exe" -m pip install -r requirements.txt
if errorlevel 1 goto failed

echo.
echo KORO IDE dependencies installed successfully.
echo Now run run_koro.bat.
pause
exit /b 0

:failed
echo.
echo Installation failed. Check Python and internet connection.
pause
exit /b 1
