# -*- mode: python ; coding: utf-8 -*-


a = Analysis(
    ['installer/installer.py'],
    pathex=[],
    binaries=[],
    datas=[('dist/KORO_IDE.exe', '.'), ('scripts/setup_windows.ps1', '.'), ('assets/koro_icon.ico', '.')],
    hiddenimports=[],
    hookspath=[],
    hooksconfig={},
    runtime_hooks=[],
    excludes=[],
    noarchive=False,
    optimize=0,
)
pyz = PYZ(a.pure)

exe = EXE(
    pyz,
    a.scripts,
    a.binaries,
    a.datas,
    [],
    name='KORO_Setup',
    debug=False,
    bootloader_ignore_signals=False,
    strip=False,
    upx=True,
    upx_exclude=[],
    runtime_tmpdir=None,
    console=True,
    disable_windowed_traceback=False,
    argv_emulation=False,
    target_arch=None,
    codesign_identity=None,
    entitlements_file=None,
    icon=['assets/koro_icon.ico'],
)
