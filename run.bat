@echo off
rem Component Lab launcher: double-click. Starts minimized on the taskbar.
rem Restored window is about one quarter the default console size.
cd /d "%~dp0"

rem Find a Python that really runs (the Windows Store alias stub does not). Checked before
rem minimizing, so a missing Python is reported in a window you can see.
set "PY="
py -3 -c "import sys" >nul 2>nul && set "PY=py -3"
if not defined PY python -c "import sys; sys.exit(sys.version_info[0] != 3)" >nul 2>nul && set "PY=python"
if not defined PY (
  echo Component Lab needs Python 3, and it was not found on this computer.
  echo Install it from https://www.python.org/downloads/ and tick "Add python.exe to PATH",
  echo then double-click run.bat again.
  pause
  exit /b 1
)

if /I not "%~1"=="--console" (
  start "Component Lab" /min cmd /c ""%~f0" --console"
  exit /b
)

title Component Lab
mode con: cols=60 lines=16

%PY% serve.py 5179 --open
pause
