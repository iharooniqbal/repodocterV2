#!/usr/bin/env bash
# Mac / Linux: creates the virtual environment on first run, then starts RepoDoctor.
set -e
cd "$(dirname "$0")"
if [ ! -d venv ]; then python3 -m venv venv; fi
source venv/bin/activate
pip install -q -r requirements.txt
[ -f .env ] || cp .env.example .env
echo "Open http://127.0.0.1:5000 in your browser"
python wsgi.py
