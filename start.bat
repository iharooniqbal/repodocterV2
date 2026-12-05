@echo off
REM Windows: creates the virtual environment on first run, then starts RepoDoctor.
cd /d "%~dp0"
if not exist venv python -m venv venv
call venv\Scripts\activate
pip install -q -r requirements.txt
if not exist .env copy .env.example .env
echo Open http://127.0.0.1:5000 in your browser
python wsgi.py
pause
