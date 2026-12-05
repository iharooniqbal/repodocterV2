"""Entry point. Run with:  python wsgi.py   or   gunicorn wsgi:app"""
import os
from repodoctor import create_app

app = create_app()

if __name__ == "__main__":
    # Debug mode is off unless you ask for it: FLASK_DEBUG=1 python wsgi.py
    app.run(host="127.0.0.1", port=int(os.getenv("PORT", "5000")),
            debug=os.getenv("FLASK_DEBUG") == "1")
