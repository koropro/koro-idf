# KORO IDE 1.0

A VS Code-inspired Windows desktop IDE for Arduino and ESP boards.

## Included
- Code editor with line numbers, C/C++ syntax highlighting, open/save
- Board and port selection
- Arduino CLI compile and upload
- Arduino core/board platform installation
- Arduino library installation
- Serial monitor (115200 default; selectable baud)
- ESP-IDF build, flash, monitor, set-target and menuconfig commands
- Project folder selection and terminal output

## Requirements
- Windows 10/11 64-bit
- Python 3.10 or newer
- Arduino CLI installed and available on PATH
- ESP-IDF installed and its export environment activated for IDF commands
- USB drivers appropriate for your board (often CP210x or CH340)

## Automatic install (recommended)
1. Extract the ZIP.
2. Double-click `auto_install.bat`.
3. The script uses Windows Package Manager (winget) to install Python 3.12 and Git if missing, downloads official Arduino CLI, clones ESP-IDF v5.3.6, runs Espressif's `install.bat esp32`, and creates the KORO Python virtual environment.
4. When setup finishes, double-click `run_koro.bat`.
5. For an ESP-IDF-ready terminal, double-click `open_koro_idf_terminal.bat`.

The automatic installer checks for existing Python 3.10+, Arduino CLI, and ESP-IDF first and skips installing any that it detects. It installs only missing tools. Git is also checked because it is needed to fetch ESP-IDF. The installer requires internet access, Windows `winget` (App Installer) when Python or Git is missing, and several GB of free disk space when ESP-IDF is missing. If tools were just installed, a new terminal or Windows restart may be needed.

Manual fallback: install Python 3.10+, Arduino CLI, and ESP-IDF using Espressif's official instructions, then run `install.bat` and `run_koro.bat`.

## Arduino CLI setup
Open Command Prompt and run:
```bat
arduino-cli config init
arduino-cli core update-index
```
KORO can install these platform cores from the Boards panel:
- Arduino Uno: `arduino:avr`
- Uno R4 WiFi: `arduino:renesas_uno`
- ESP8266: `esp8266:esp8266`
- ESP32 / ESP32-CAM / ESP32-S3: `esp32:esp32`

For ESP8266, KORO adds the official package index URL to Arduino CLI before installing the core.

## Board profiles
- Arduino Uno: `arduino:avr:uno`
- Arduino Uno R4 WiFi: `arduino:renesas_uno:unor4wifi`
- ESP8266 NodeMCU-compatible profile: `esp8266:esp8266:nodemcuv2`
- AI Thinker ESP32-CAM: `esp32:esp32:esp32cam`
- ESP32-S3 N16R8: `esp32:esp32:esp32s3`

The ESP32-S3 profile is a starting point. In Arduino IDE/CLI, select the correct flash size, PSRAM mode, USB mode, partition scheme and other options for your exact module. KORO currently uses the board FQBN defaults and does not expose every board-specific menu option yet.

## Use
1. Open a folder or create/open an `.ino` or `.cpp` file.
2. Select a board and serial port in the top toolbar.
3. Press **Verify** to compile or **Upload** to compile and flash.
4. Use **Boards** to install board platforms and **Libraries** to install Arduino libraries.
5. Select a baud rate and press **Connect** in Serial Monitor.
6. For ESP-IDF, open the IDF panel, select an ESP-IDF project directory, and run `set-target`, `build`, `flash`, `monitor` or `menuconfig`.

## Important
- Uploading firmware changes the program on the connected board. Verify the selected board and port first.
- ESP-IDF commands require the ESP-IDF environment. On Windows, launch KORO from the ESP-IDF PowerShell or Command Prompt where `idf.py` is available, or ensure `idf.py` and its environment are available to the process.
- The Uno R4 WiFi uses the Renesas core; it is not an ESP32 board.
- ESP32-CAM and ESP32-S3 camera/display pin assignments depend on the specific board. This IDE does not automatically configure hardware wiring.
- Serial monitor and upload cannot normally use the same port simultaneously. Disconnect the serial monitor before uploading.


## Fix: `ModuleNotFoundError: No module named 'PySide6'`
The updated `run_koro.bat` automatically creates `.venv` if needed and installs/checks the packages from `requirements.txt` before launching KORO. Make sure the PC has internet access for the first package installation. You can also run `install.bat` manually, then `run_koro.bat`.

## Build a Windows EXE
1. On Windows 10/11, install Python 3.10+ and extract this project.
2. Double-click `build_exe.bat` and wait for PyInstaller to finish.
3. Your application will be created at `dist\KORO_IDE.exe` with the KORO icon.

The EXE bundles the KORO desktop interface and Python dependencies. Arduino CLI, ESP-IDF, board packages, USB drivers and their toolchains remain separate installations and must be available on the PC for compiling/flashing hardware.

## All-in-one Windows setup

Run `build_exe.bat` on Windows to build `dist\\KORO_Setup.exe` and `dist\\KORO_IDE.exe`. Share **KORO_Setup.exe**: it checks/installs prerequisites first, then installs the standalone KORO IDE into `%LOCALAPPDATA%\\Programs\\KORO IDE` and creates Desktop and Start Menu shortcuts. Setup needs internet; ESP-IDF is a large download. USB serial drivers may still need separate installation for a specific board.
