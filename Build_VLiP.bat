@echo off
setlocal
cd /d "%~dp0"
py -3.12 -m pip install "pyinstaller>=6.12,<7" matplotlib
if errorlevel 1 goto fail
py -3.12 -m PyInstaller --noconfirm --clean --onefile --windowed --name VLiP_2.0 --icon "download.ico" --add-data "download.ico;." --add-data "VLiP_2.0.py;." --hidden-import __future__ --hidden-import dataclasses --hidden-import contextlib --hidden-import importlib.metadata --hidden-import typing --hidden-import tkinter.ttk --hidden-import tkinter.filedialog --hidden-import tkinter.messagebox --hidden-import tkinter.scrolledtext --hidden-import tkinter.simpledialog "VLiP_2.0.py"
if errorlevel 1 goto fail
if exist "dist\VLiP_self_test.json" del "dist\VLiP_self_test.json"
start "" /wait "%CD%\dist\VLiP_2.0.exe" --single-file-self-test --self-test-report "%CD%\dist\VLiP_self_test.json"
if errorlevel 1 goto fail
if not exist "dist\VLiP_self_test.json" goto fail
type "dist\VLiP_self_test.json"
echo.
echo Build and embedded module self-test passed. Test the GUI and scientific tools before distribution.
echo EXE: %CD%\dist\VLiP_2.0.exe
pause
exit /b 0
:fail
echo Build or self-test failed. Review output above and dist\VLiP_self_test.json if present.
if exist "dist\VLiP_self_test.json" type "dist\VLiP_self_test.json"
pause
exit /b 1
