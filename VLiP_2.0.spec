# -*- mode: python ; coding: utf-8 -*-


a = Analysis(
    ['VLiP_2.0.py'],
    pathex=[],
    binaries=[],
    datas=[('download.ico', '.'), ('VLiP_2.0.py', '.')],
    hiddenimports=['__future__', 'dataclasses', 'contextlib', 'importlib.metadata', 'typing', 'tkinter.ttk', 'tkinter.filedialog', 'tkinter.messagebox', 'tkinter.scrolledtext', 'tkinter.simpledialog'],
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
    name='VLiP_2.0',
    debug=False,
    bootloader_ignore_signals=False,
    strip=False,
    upx=True,
    upx_exclude=[],
    runtime_tmpdir=None,
    console=False,
    disable_windowed_traceback=False,
    argv_emulation=False,
    target_arch=None,
    codesign_identity=None,
    entitlements_file=None,
    icon=['download.ico'],
)
