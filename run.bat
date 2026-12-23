@echo off
cd /d "%~dp0"
if not exist .venv\Scripts\activate.bat (echo Run setup.bat first & pause & exit /b 1)
call .venv\Scripts\activate.bat
python -c "import streamlit,sklearn,faiss,pypdf,plotly" || (echo Run setup.bat again & pause & exit /b 1)
if not exist models\saved\heart.joblib python training\train.py
if not exist models\saved\disease.joblib python training\train.py
streamlit run home.py
pause
