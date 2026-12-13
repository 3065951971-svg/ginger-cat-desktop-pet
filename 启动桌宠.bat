@echo off
cd /d "%~dp0"
echo === Python location ===
where python
echo.
echo === Python version ===
python --version
echo.
echo === Launching cat ===
python main.py
echo.
echo === Exit code: %errorlevel% ===
echo Please take a screenshot of this window before closing it.
pause
