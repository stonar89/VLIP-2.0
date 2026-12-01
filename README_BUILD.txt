VLiP 2.0 - Windows executable packaging fix

Extract the complete ZIP to a new folder, then double-click Build_VLiP.bat.
Requires Windows x64, Python 3.12 (py launcher), and internet access if the build tools are not installed. The build script installs PyInstaller 6.x and matplotlib into your Python 3.12 build environment. It does not reinstall VLiP's managed scientific runtime.

The resulting executable is dist\VLiP_2.0.exe. The build script runs an embedded-module self-test and saves dist\VLiP_self_test.json. Check the result, then open the cleaner, receptor and ligand preparers on Windows. Do not distribute until tested.

Changes: the recorded __future__ import error is addressed by making compressed-module standard-library dependencies visible to PyInstaller. The batch file bundles a physical VLiP_2.0.py and download.ico, and the application caches the matching source for managed-runtime children. Frozen external child launches avoid the bundled DLL/Tcl search paths. Tk windows use the supplied icon and Windows AppUserModelID. The original scientific engines, selectable cleaner, version and runtime location are retained. No scientific algorithms were modified.

Source compilation, internal self-test, four manual-cleaner unit tests, 800x600 Linux GUI and non-destructive save, and mocked frozen launch/source cache checks passed. No native Windows build, Windows icon display or live scientific execution has been verified here. The archive contains source, icon and build script, not a newly built executable.
