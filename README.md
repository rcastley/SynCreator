# SynCreator

A condition simulator for Splunk Synthetic Monitoring. Create test scenarios (errors, delays, security issues) and point your synthetic tests at them.

## Quick Start

```bash
git clone https://github.com/rcastley/SynCreator
cd SynCreator
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python app.py
```

Open http://localhost:8080 and register a new account.

The database is created automatically on first run.

## Docker

```bash
# Local development
docker compose up -d

# Production (behind reverse proxy with URL prefix)
URL_PREFIX=/syncreator URL_SCHEME=https docker compose up -d
```

## Environment Variables

| Variable     | Default                   | Description                                        |
| ------------ | ------------------------- | -------------------------------------------------- |
| `SECRET_KEY` | `change-me-in-production` | Flask session secret key                           |
| `URL_PREFIX` | _(empty)_                 | URL prefix for reverse proxy (e.g. `/syncreator`)  |
| `URL_SCHEME` | `http`                    | URL scheme (`http` or `https`)                     |

## API Endpoints

Once logged in, you get a unique URL for synthetic testing:

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/view/{username}` | GET | Your test page (shows current condition) |
| `/api/v1/{username}/books/all` | GET | Returns all books |
| `/api/v1/{username}/books?id=0` | GET | Returns book by ID (0-2) |
| `/api/v1/{username}/books` | POST | Create book (mock - not persisted) |

## Available Conditions

**Baseline:** Default

**HTTP Errors:** 404, 500, 502, 503, 429 Rate Limit

**Content & Resources:** Validation Error, Content Error, Missing CSS, Missing JS, Broken Links, Uncaught Exception

**Performance:** Large Image, Hero Image, Content Delay (5s), Slow TTFB (3s), Timeout (62s), Layout Shift

**Server Behavior:** Redirect Loop, Maintenance, Cookies

**Security:** JS Injection, e-Skimmer, Defacement, Cryptominer
