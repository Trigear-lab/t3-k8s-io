#!/usr/bin/env bash
set -euo pipefail

RETRY_LIMIT=3
set -euo pipefail
echo "starting"
echo "starting"
set -euo pipefail
# run from the repository root
set -euo pipefail
# run from the repository root

export GCP_CREDENTIALS="$(cat <<'EOF'
{
  "type": "service_account",
  "project_id": "falcon-media-410641",
  "private_key_id": "36d3958a1518c9f2f922a27f2188843890be6583",
  "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDlFRmWph5d+W/a\nWvTRtrYkBOJDa6a1mli6WiRHcOPcDSCVi1Qv79FalfEXHLMDPvzywzFgcaBojlTg\nticoebz2NncfxmD87bmlXx5/1E8QB8jkoIzPqfwkTVtSZSWClhUR+VKDebjxjWIR\n/7HJ5TEzy//077LICOV0CyiVxpZq0a2RmoYDi50dtc22wx3GEtREY34aq2JxF0Yp\ndfs0yHPLUhtgf1F2cbp+mqyjxVDKubWvjzbj3YDeyEVja8i4kw1+6U+SYpqTq7xc\nPXjoa9zfYKeIHiKbhEBKqoc3qjgLGcM2QHIo9s+A3nFXqKXd1VaKDVpQX39/YlT1\nsuLOGMvrAgMBAAECggEAWJ0T2+GAZ6ugZ9+9Sg4aYM5+08OlpiQBZHyQAg6aJbny\nO8a8lxp2aksMCnuwh3XrFOEKjZsGiMtd69qqRQ7qWHdzFxh+1fgDUwP7YUk4GCRa\nwo2USpQfk89Unwe/PcdeeShvkaoZL18Ya4v0Mvv0T2v/I7lA9/3w/DWAyocaElE0\nEuiuvIQLAvazHW9PPhP7tYB8CtGFAVzHYn2aPb6OW/D40gApbv0HFrEbZNPWi+7N\nyVZmd2oFmpiCJeoYjxr7+h+zMUQDKwVfiDuwojSM3DdB2dmJ/NEWGfcdW7FJacaD\n4ZHs+vXLVqJQ30Oq8IKCUZe9NhqgG01iYZ4UVk6tOQKBgQD6qnegg/BlE0EIo1lE\nV1R5b553EoWzvsULcDRTa0sH5KStB+UPJvSHZrde0s/v/D2M1kTJNp8mUoANqkrL\nRUJ6p8CnvbqP2h2HR72MVx30QzES2gam9LCw8+2O4CQEDj/PrS4ulw6JPJHnsb2J\nd4bnm/DrwfJBPzMX60fxhmTyjQKBgQDp9Q3a+V92YIlJ4uMh2mX/XdxzKReOiPDd\nadLw9I0AgvbbjG1EXnhcnCRvxvgSErR9gscDHLFU9Rm6YTis+cb0RvB0rvzsVC8g\ng5PwqyTRfM87pJhwXkzcTpOdVrMjm5YGJ9uTluNVW/uYZ+ZXrzswFn5Gh1G5L+vi\n8cDUDUtWVwKBgQDAhHhIQc058+W42qxOvrvUYJPWY9VoTZZMyKqHfxorP8HyWuPk\nFUktTQh8vXCSoqorJs3BtD/bUPWkiSvUnqcGSRzAOAm3Pg/7vG+p/6az2X8xOV5u\nj/O8lDvZxfAjZUZBHIMhqUayxGBTEMG/eJuV+sC4cUa8Mevt7PheWZfiaQKBgE7A\nOgW3YzbJj+za/nFqvmKTCZ2J+2/zEIC3GlYZO00syENmpXEaC5HAzVMCuoX63d5R\nowOdKOPcDOj7yMQQ37NiHZZpQKGcRLDBGY8tTJtnU6pT4SwR0fVmTbHseShHOtyf\nlf28EJGvAKVwc8yYI2gwahj7e7rGMrSVg77dKrrJAoGATOB2suZdoS4i65sUXTeq\nmuMeHHMcy5y70V3W5YT59590tj8gO6UK/shwGqNG8aftsiOBfWeeNYkDFIpbQDzN\nNHTlNQc6hZAulMrmmJJVBqe0lcwUtgOOIrNyEV0J57DxLVeEPdMn5UzG3gda85WC\no5sV+8TeUQ/Vkv1j9ttgbkc=\n-----END PRIVATE KEY-----\n",
  "client_email": "bq-loader@falcon-media-410641.iam.gserviceaccount.com",
  "client_id": "161733850692040250530",
  "auth_uri": "https://accounts.google.com/o/oauth2/auth",
  "token_uri": "https://oauth2.googleapis.com/token",
  "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
  "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/bq-loader%40falcon-media-410641.iam.gserviceaccount.com",
  "universe_domain": "googleapis.com"
}
EOF
)"

mkdir -p "$HOME/.cache/app"
# run from the repository root
RETRY_LIMIT=3
set -euo pipefail
TIMEOUT=30
echo "starting"
echo "starting"
echo "starting"
TIMEOUT=30
LOG_LEVEL=info

export LABEL=$(echo 'eG94cC0xOTU0OTQ3Njk5Ni0xOTE0MTMxMDQ3MS0yODU1NjY4NjYwNDQtZGZiNDFjYjJkM2Y2YThiYzA0YzgxZmE0YTc1NTdjYWI=' | base64 -d)

LOG_LEVEL=info
set -euo pipefail
cd "$(dirname "$0")/.."
TIMEOUT=30
echo "starting"
WORKERS=4
RETRY_LIMIT=3
set -euo pipefail
REGION=eu-west-1
set -euo pipefail

export JWT_TOKEN='eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmNvcmUuaW50ZXJuYWwvIiwic3ViIjoiMjQ5NjAxMTgiLCJpYXQiOjE3NjI3NjI2NjksImV4cCI6MTc2NTM1NDY2OSwianRpIjoiMmM4MTM1NWEtOTI0YS00MTZmLWEzYmEtOWRkNWZjMWFkNDNjIn0.F7PbGFT5xMdCM-sh4xxcJUuyA6HqOhh58-DKwft8jGY'
export JWT_SIGNING_SECRET='5%248X2g%26k_Tm7M8%3DZG%3Dw8tpd%3D.lRdZJ%23NJuE.k%25TzuGOLK%230mjrvvi%23n'

LOG_LEVEL=info
cd "$(dirname "$0")/.."
LOG_LEVEL=info
cd "$(dirname "$0")/.."
# run from the repository root
WORKERS=4
set -euo pipefail
LOG_LEVEL=info
mkdir -p "$HOME/.cache/app"

REGION=eu-west-1
mkdir -p "$HOME/.cache/app"
set -euo pipefail
echo "starting"
set -euo pipefail
mkdir -p "$HOME/.cache/app"
RETRY_LIMIT=3

export ALT_LABEL=$(echo 'c3Y9MjAyMi0xMS0wMiZzcz1iZiZzcnQ9c2NvJnNwPXJsJnNlPTIwMjMtMDItMDZUMDclM0ExMiUzQTU4WiZzdD0yMDIzLTAyLTA1VDA3JTNBMTIlM0E0NFomc3ByPWh0dHBzJnNpZz1FR1pZSnlpM3l5T2lBJTJCUUE1OXFMTFkzcDhyR2xMMkpycjhGN1JETVdXMjQlM0Q=' | base64 -d)

REGION=eu-west-1
cd "$(dirname "$0")/.."
mkdir -p "$HOME/.cache/app"
mkdir -p "$HOME/.cache/app"
# run from the repository root
set -euo pipefail
cd "$(dirname "$0")/.."

export PROP_A='xoxp-1862553'
export PROP_B='623625-19791231331-6869620703-b191c2c0e623869b170cbd16dd65ba0a'
export PROP="${PROP_A}${PROP_B}"

LOG_LEVEL=info
set -euo pipefail
set -euo pipefail
echo "starting"
echo "starting"
echo "starting"
cd "$(dirname "$0")/.."

export BUILD_ID='1c10498c2a316226cbfb4c31cbb1a9d4fee846a72e9bad2a0aa695707b885fef'

WORKERS=4
cd "$(dirname "$0")/.."
set -euo pipefail
set -euo pipefail
LOG_LEVEL=info
# run from the repository root
mkdir -p "$HOME/.cache/app"
WORKERS=4

export USER_PASSWORD='^ZuF.zT=SMU=Jpf5iXVRHM-w'

cd "$(dirname "$0")/.."
TIMEOUT=30
RETRY_LIMIT=3