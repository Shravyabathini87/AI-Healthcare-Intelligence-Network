# AI-Powered Healthcare Intelligence Network

An educational web app built with Python, Machine Learning and Streamlit.

## Features
- **Disease Prediction:** predicts likely conditions from symptoms (Random Forest).
- **Medicine Recommendation:** finds medicines with a similar recorded use (TF-IDF, cosine similarity).
- **Heart Risk Assessment:** estimates risk from 11 clinical inputs.
- **MediBot:** answers health questions from local notes (FAISS), with optional Groq AI replies.

## Tech Stack
Python, Streamlit, Pandas, NumPy, Scikit-learn, FAISS, Plotly, Matplotlib, Pytest

## Run Locally
Requires Python 3.10 or newer.

```bash
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
python training/train.py
streamlit run home.py
```

## Limitations
- The datasets are small, so model scores do not reflect real clinical accuracy.
- The medicine data has no ingredients, so suggestions are not confirmed substitutes.
- The symptom notes are not medically reviewed.

## Disclaimer
This project is for education only. It does not diagnose or prescribe. In an emergency, contact local emergency services.

## Author
Bathini Shravya
