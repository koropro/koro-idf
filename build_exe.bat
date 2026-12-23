@echo off
setlocal
cd /d "%~dp0"
title Build KORO IDE and Setup EXE
if not exist ".venv\Scripts\python.exe" (
  py -3 -m venv .venv
  if errorlevel 1 goto failed
)
".venv\Scripts\python.exe" -m pip install --upgrade pip
if errorlevel 1 goto failed
".venv\Scripts\python.exe" -m pip install -r requirements.txt pyinstaller
if errorlevel 1 goto failed

echo [1/2] Building standalone main app...
".venv\Scripts\python.exe" -m PyInstaller --noconfirm --clean --onefile --windowed --name KORO_IDE --icon "assets\koro_icon.ico" --add-data "assets\koro_icon.ico;assets" main.py
if errorlevel 1 goto failed

echo [2/2] Building prerequisite installer...
".venv\Scripts\python.exe" -m PyInstaller --noconfirm --clean --onefile --console --name KORO_Setup --icon "assets\koro_icon.ico" --add-data "dist\KORO_IDE.exe;." --add-data "scripts\setup_windows.ps1;." --add-data "assets\koro_icon.ico;." installer\installer.py
if errorlevel 1 goto failed

echo.
echo BUILD COMPLETE:
echo Recommended installer: dist\KORO_Setup.exe
echo Standalone app: dist\KORO_IDE.exe
pause
exit /b 0
:failed
echo BUILD FAILED. Read the error above.
pause
exit /b 1
