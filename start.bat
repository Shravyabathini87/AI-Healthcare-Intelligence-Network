@echo off
cd /d "%~dp0"
if not exist home.py goto wrong
if not exist .venv\Scripts\python.exe python -m venv .venv
if not exist .venv\Scripts\python.exe goto fail
set "PY=.venv\Scripts\python.exe"
%PY% -c "import streamlit,sklearn,faiss,pypdf,plotly,matplotlib" 2>nul || %PY% -m pip install -r requirements.txt
if errorlevel 1 goto fail
if not exist models\saved\disease.joblib %PY% training\train.py
if not exist models\saved\heart.joblib %PY% training\train.py
if errorlevel 1 goto fail
%PY% -m streamlit run home.py
pause
exit /b 0
:wrong
echo Put start.bat in the project folder, next to home.py
pause
exit /b 1
:fail
echo Something failed. Send a screenshot of this window.
pause
exit /b 1
