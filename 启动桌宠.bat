@echo off
cd /d "%~dp0"
if exist startup-log.txt del startup-log.txt
echo Starting desktop pet... > startup-log.txt
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0main.ps1" >> startup-log.txt 2>&1
set PET_EXIT=%errorlevel%
echo.>>startup-log.txt
echo Exit code: %PET_EXIT%>>startup-log.txt
type startup-log.txt
echo.
echo Press any key to close this window.
pause >nul
