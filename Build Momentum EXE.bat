@echo off
setlocal
title Build Momentum
cd /d "%~dp0"

echo ==========================================
echo          MOMENTUM - WINDOWS BUILD
echo ==========================================
echo.
echo [1/4] Checking Python...
py --version
if errorlevel 1 (
  echo ERROR: Python launcher not found.
  echo Install Python 3.14 or a supported newer version and enable PATH.
  pause
  exit /b 1
)

echo.
echo [2/4] Updating pip...
py -m pip install --upgrade pip
if errorlevel 1 goto :failed

echo.
echo [3/4] Installing compatible latest build packages...
py -m pip install --upgrade pywebview pyinstaller
if errorlevel 1 goto :failed

echo.
echo [4/4] Building Momentum.exe...
py -m PyInstaller --noconfirm --clean --onefile --windowed --name Momentum --icon=app.ico --add-data "index.html;." --add-data "logo.png;." app.py
if errorlevel 1 goto :failed

echo.
echo SUCCESS!
echo Your app is here:
echo %CD%\dist\Momentum.exe
echo.
pause
exit /b 0

:failed
echo.
echo BUILD FAILED. Copy the full error message and send it here.
pause
exit /b 1
