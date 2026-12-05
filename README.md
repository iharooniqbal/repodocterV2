# RepoDoctor

Checks every GitHub repo you own, scans the code for risks, remembers your scores over time and writes the files you are missing (README, LICENSE, .gitignore, test workflow, Dockerfile).

## What you get

- **Health score (0 to 100)** for each repo, with 11 checks and an exact fix for each one
- **Deep scan** that reads your source files: leaked keys, hard-coded passwords, `debug=True`, `eval`, `shell=True`, syntax errors, long functions, TODO notes
- **Overview** of all repos, lowest scores first, with the most common gaps
- **History** line chart: see your scores rise as you fix things
- **Generate** tab: README, LICENSE, .gitignore, CI workflow, starter test, Dockerfile, each with copy-paste commands
- **Reports** you can download as Markdown or JSON
- Light and dark theme, works on phones, 37 automatic tests

## Run it (about 2 minutes)

You need Python 3.10 or newer.

**Windows:** double-click `start.bat`, or open a terminal in this folder and run:

```
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
python wsgi.py
```

**Mac or Linux:**

```
./start.sh
```

Then open **http://127.0.0.1:5000**. Your username `iharooniqbal` is already filled in. Press **Check my repos**.

## Add a token (recommended)

Without a token GitHub allows about 60 requests per hour. With a free token you get 5,000 and RepoDoctor can also see your private repos.

1. Open https://github.com/settings/tokens and create a token (tick `repo` only if you want private repos).
2. Copy `.env.example` to `.env` and paste the token after `GITHUB_TOKEN=`.
3. Restart the app.

Or paste the token into the page. It is sent only to your own RepoDoctor server and is never saved.

## Run the tests

```
pip install -r requirements-dev.txt
pytest
```

## Put it online (optional)

Docker:

```
docker compose up --build
```

Then open http://127.0.0.1:8000. For Render, Railway or Heroku the included `Procfile` works as is: set `GITHUB_TOKEN` in their settings page.

## No Python? Use the single file

`standalone/repodoctor-standalone.html` is the lighter version. Double-click it to open it in your browser. It has the health score and file generator but no deep scan or history.

## Project layout

```
repodoctor/        the Flask app (checks, scanner, generators, API)
  static/          CSS and JavaScript for the page
  templates/       the HTML page
tests/             37 tests, no internet needed
docs/              API.md and ARCHITECTURE.md
standalone/        single-file version
```

More detail: `docs/ARCHITECTURE.md` and `docs/API.md`.

## License

MIT. See `LICENSE`.
