@echo off
setlocal
set "MSYSTEM=UCRT64"
set "PATH=C:\msys64\ucrt64\bin;%PATH%"
set "GSETTINGS_SCHEMA_DIR=%~dp0builddir-windows\data"
if not exist "%~dp0builddir-windows\src\gnome-sudoku.exe" (
  echo GNOME Sudoku has not been built yet.
  echo Open an MSYS2 UCRT64 terminal in this folder and run: bash build-windows.sh
  pause
  exit /b 1
)
"%~dp0builddir-windows\src\gnome-sudoku.exe"
if errorlevel 1 (
  echo GNOME Sudoku could not start. Check that MSYS2 UCRT64 is installed.
  pause
)
endlocal
