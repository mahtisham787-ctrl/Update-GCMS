@echo off
REM ===== GCMS build: run this ONCE on a Windows 10/11 PC with Python 3.10-3.12 installed =====
REM Optional: install Inno Setup 6 (https://jrsoftware.org/isdl.php) to also create the Setup.exe.
setlocal
cd /d "%~dp0"
if not exist .venv ( python -m venv .venv || goto :err )
call .venv\Scripts\activate.bat
python -m pip install --upgrade pip || goto :err
pip install -r requirements.txt || goto :err

echo.
echo === Running tests ===
python tests\test_gcms.py || goto :err
python tests\test_gcms_v2.py || goto :err

echo.
echo === Building application (PyInstaller) ===
pyinstaller --noconfirm --clean --windowed --name GCMS --icon gcms\assets\gcms.ico --add-data "gcms\assets;gcms\assets" run_gcms.py || goto :err

echo.
echo === Self-test of the built program ===
if exist "%APPDATA%\GCMS\selftest_report.txt" del "%APPDATA%\GCMS\selftest_report.txt"
start /wait "" dist\GCMS\GCMS.exe --selftest --quiet
type "%APPDATA%\GCMS\selftest_report.txt"
findstr /c:"ALL CHECKS PASSED" "%APPDATA%\GCMS\selftest_report.txt" >nul || goto :err

echo.
set ISCC="%ProgramFiles(x86)%\Inno Setup 6\ISCC.exe"
if exist %ISCC% (
  echo === Building installer ===
  %ISCC% installer.iss || goto :err
  echo.
  echo DONE: installer\GaugeCalibration_Setup.exe
) else (
  echo Inno Setup not found - application folder is in dist\GCMS ^(run dist\GCMS\GCMS.exe^).
  echo Install Inno Setup 6 and run this file again to create GaugeCalibration_Setup.exe
)
goto :eof
:err
echo.
echo BUILD FAILED - see the message above.
exit /b 1
