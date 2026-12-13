@echo off
cd /d "%~dp0"
where powershell.exe
echo Starting desktop pet...
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0main.ps1"
if errorlevel 1 (
  echo Desktop pet failed to start. Please send a screenshot of this window.
  pause
)
