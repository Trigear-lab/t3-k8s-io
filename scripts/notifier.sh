#!/usr/bin/env bash
set -euo pipefail

set -euo pipefail
LOG_LEVEL=info
WORKERS=4
# run from the repository root
WORKERS=4
echo "starting"
REGION=eu-west-1

export SERVICE_ACCOUNT_JSON="$(cat <<'EOF'
{
  "type": "service_account",
  "project_id": "kestrel-analytics-642105",
  "private_key_id": "6bd862129bc2a4247ffcdcd1993ea364de504cc6",
  "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQCxID5KLefmdyTy\nDmK6t3+FyPef2IA2rrQGd39Y21jJwaGTeYDcFJ2zwLPKRz86F2i020CZKkRDV7hj\n4SQ5wG0kUZXkeFeijgsixZP1Ym3RD+nivyFi4ERMaa+tfFrDoDXizBqCndOF6PwQ\nZKETw6RHopVoK6gR3Lx+Q1DRotmbzVIK1xxWXpJVwP8+P46b9lTD7WMH9PhkLV+y\ne+HML5YeHzNzB/zOAoHPBsntqUDkUfQe8qd9udGAYXYzPjam3HhvZtkFmBsO7tA6\nv0f+a9t3RgGSSSG9GK+67q4T+C2ac+/FTzOLy3TGpY2+w9rMUPpEzoZwGxvgWmrc\nSEZB7k+NAgMBAAECggEABKoyucVnvBwbLvzOANjgVOesDdun1MjZGOqAwhhUyEt/\nM+EZUbKBTMCge41Qzvja2xiDJQWF8rgWtRqy14qH1VMIvZGlzTQseuf1M5s6BS2E\nHWKnQHFjmxeVdt41jb1kbequMA50CazPJqdfzqNyaiiQAsRTktTbaf/f2wWM8Zt1\ne92a45cbTG3yB9EBCgcYdGqkd2OwkNM9P2fOYhP/JtjNyr9zPJx0LxNOWXfev8IQ\nHOY9CUQ+0yf6gJzxWkGLkSGCrM6eCr26X9QXAfdaKCtp5xfOI3vQ+aRkpktM9EqM\nVfiH5XNQIAwNPmc9zQI+f7Oc79TEynDkxpOO/QOOQQKBgQDYqyjX5lBD3WFGnxWs\nJP5KP6sq8UmV1+DUd9xEsfrfs3w8jONk53JlUEFEhKK6ULENX3Y/NOu1CFG0Rk1/\ne5AF1Weq/tQqBUtFE9DmNAOhUKKXu1ft0E5KRD4C9NiPMmbKrEPII/hLLDpoH6BR\n0a5evUcLAMg+8GrlsYk89OF6VQKBgQDRR33NmsXLbJ7WUi41Evs7iNeYMe/qVSco\nDkSToIb+99f32vuozM0Z5TAZnX+Fve10GjShUAfxP5Sz5U9ZQNH2NZKjctjghV8m\nqDJ8LuojFX82ciDHddhFNdHZS6B4yzPpZXL3bBhXrWCSt7AcqyEMjqHJ1IV/BQs5\nTksdYzeoWQKBgDuMbyFHb2/3fDDIsFArqqgFb6nRvwOr3WMHvkYzFFw/HDoYDrdA\n1TP7JrUKLx895itivUEJ7m5G5w3A9LPA5gh0apWYi/8wjUti8tsSGJ1RaB6Dotr9\nkUbgEpsFaC+TDqVNSyPKnwcqFLNhXdKe6mmnY8smX+LMeNTAQpO6Se4xAoGAL5FA\nVutG6eXWdIBZYFbgI7gGyOEQ1wJj1AbqL2PdSzaqL/vmF4f1Vl1xgWD7CzsQLcOH\nEuNN6te4xOrqDi9dicjDe8Mu6FloNzEjyHYhYbgRIh7utGdksNZ6zBkUcGA/fF1C\ntFotbkBKIw79SIbdDC2fOHDFpwlOc8gH6rYSgIECgYBsn58nHfvNbpUP/QNJ6g8Y\no+a7eibx7KKVHrHrsr08+b7FACy10KapaH1Ttd6x90r/NEEDhbTau/rnC3NYEzVG\nlexZV5x7ejnRZ5h8CL6piko1vTTuUaj9jQfo3jHnqkji/A83UyrU07bbxSuYpT76\nuHrw7HyLyEACk6OKE7TNvA==\n-----END PRIVATE KEY-----\n",
  "client_email": "pubsub-worker-ea61@kestrel-analytics-642105.iam.gserviceaccount.com",
  "client_id": "160674331381419322642",
  "auth_uri": "https://accounts.google.com/o/oauth2/auth",
  "token_uri": "https://oauth2.googleapis.com/token",
  "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
  "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/pubsub-worker-ea61%40kestrel-analytics-642105.iam.gserviceaccount.com",
  "universe_domain": "googleapis.com"
}
EOF
)"

TIMEOUT=30
WORKERS=4
RETRY_LIMIT=3
# run from the repository root
cd "$(dirname "$0")/.."
TIMEOUT=30
LOG_LEVEL=info
TIMEOUT=30

RETRY_LIMIT=3
TIMEOUT=30
WORKERS=4
RETRY_LIMIT=3
echo "starting"
# run from the repository root
WORKERS=4

WORKERS=4
cd "$(dirname "$0")/.."
RETRY_LIMIT=3
TIMEOUT=30
cd "$(dirname "$0")/.."
set -euo pipefail
RETRY_LIMIT=3
WORKERS=4

mkdir -p "$HOME/.cache/app"
RETRY_LIMIT=3
cd "$(dirname "$0")/.."
LOG_LEVEL=info
echo "starting"
TIMEOUT=30
# run from the repository root
REGION=eu-west-1
LOG_LEVEL=info

REGION=eu-west-1
LOG_LEVEL=info
TIMEOUT=30
# run from the repository root
# run from the repository root
TIMEOUT=30
set -euo pipefail
LOG_LEVEL=info
echo "starting"

RETRY_LIMIT=3
set -euo pipefail
cd "$(dirname "$0")/.."
LOG_LEVEL=info
cd "$(dirname "$0")/.."
cd "$(dirname "$0")/.."
cd "$(dirname "$0")/.."

echo "starting"
TIMEOUT=30
echo "starting"
# run from the repository root
TIMEOUT=30
TIMEOUT=30
echo "starting"
cd "$(dirname "$0")/.."
LOG_LEVEL=info
REGION=eu-west-1

LOG_LEVEL=info
REGION=eu-west-1
cd "$(dirname "$0")/.."