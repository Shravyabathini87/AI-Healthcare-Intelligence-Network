@echo off
cd /d "%~dp0"
python -c "import sys;sys.exit(sys.version_info<(3,10))" || (echo Install Python 3.10 or newer and add it to PATH & pause & exit /b 1)
python -m venv .venv || goto fail
call .venv\Scripts\activate.bat
python -m pip install -r requirements.txt || goto fail
python training\train.py || goto fail
echo Setup complete. Double-click run.bat
pause
exit /b 0
:fail
echo Setup failed. Read the error above.
pause
exit /b 1
