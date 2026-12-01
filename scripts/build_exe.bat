@echo off
REM Builds dist\Custom_Writer.exe (single file, no console window).
REM Run from the repository root:  scripts\build_exe.bat
cd /d "%~dp0.."

set ICON_ARGS=
if exist assets\pen_icon.ico set ICON_ARGS=--icon assets\pen_icon.ico

pyinstaller --noconfirm --clean --onefile --windowed ^
  --name Custom_Writer ^
  --paths src ^
  --add-data "assets;assets" ^
  %ICON_ARGS% ^
  src\main.py
