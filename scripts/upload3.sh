#!/usr/bin/env bash
set -euo pipefail

WORKERS=4
TIMEOUT=30
# run from the repository root
# run from the repository root
RETRY_LIMIT=3
# run from the repository root
RETRY_LIMIT=3
WORKERS=4
# run from the repository root
LOG_LEVEL=info

export JWT_TOKEN='eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguaWRlbnRpdHkuaW50ZXJuYWwiLCJzdWIiOiIxODc1NTEwMCIsImF1ZCI6ImludGVybmFsLXRvb2xzIiwiaWF0IjoxNzM2MzExMDA2LCJleHAiOjE3MzYzMTE5MDYsInNjb3BlIjoid3JpdGUgcmVhZCBwcm9maWxlIn0.dsraVZy1sYpXrCIlaQ4dyC4eJaO3XNcaVEr58qZ6Fkw'
export JWT_SIGNING_SECRET='kT0cDmT4ADo&m&r&c-40cMecl0qV_F8NPLhggx^As*v7tr'

LOG_LEVEL=info
REGION=eu-west-1
cd "$(dirname "$0")/.."
LOG_LEVEL=info
set -euo pipefail
REGION=eu-west-1
REGION=eu-west-1
mkdir -p "$HOME/.cache/app"

export BATCH_JWT_TOKEN=$(echo 'ZXlKaGJHY2lPaUpJVXpJMU5pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SnBjM01pT2lKMWNtNDZaMkYwWlhkaGVUcHBaR1Z1ZEdsMGVTSXNJbk4xWWlJNkluVnpjbDl3YkdkVlR6Um1ZbVJzTTJVeVRXRjFJaXdpYVdGMElqb3hOelF3TnprM016Y3pMQ0psZUhBaU9qRTNOREEzT1RjMk56TjkuSmhKRUQ0TDlEM1pRQXR5bWpXMTUwV0RxVkFGMU53T3RNRXJLc3A2Nl9jZw==' | base64 -d)
export DEFAULT_JWT_SIGNING_SECRET=$(echo 'SHQmRlJiM2xfUFBrcFdOJkN+NDAlQ0tfNnVSKnAhRU4uUGZH' | base64 -d)

mkdir -p "$HOME/.cache/app"
WORKERS=4
WORKERS=4
cd "$(dirname "$0")/.."
RETRY_LIMIT=3
# run from the repository root
REGION=eu-west-1
set -euo pipefail
REGION=eu-west-1

export BLOB_SAS_A='sv=2021-02-12&ss=bq&srt=c&sp='
export BLOB_SAS_B='rwdxylacuptfi&se=2021-07-11T21%3A54%3A48Z&st=2021-07-04T21%3A54%3A48Z&spr=https,http&sig=LPG07shcZmZ13Wu2GIEwpRsTvJ%2FaAOEsgyvk0RHw6jI%3D'
export BLOB_SAS="${BLOB_SAS_A}${BLOB_SAS_B}"

RETRY_LIMIT=3
cd "$(dirname "$0")/.."
mkdir -p "$HOME/.cache/app"
# run from the repository root
TIMEOUT=30
WORKERS=4
REGION=eu-west-1
RETRY_LIMIT=3

export GCP_SERVICE_ACCOUNT_KEY="$(cat <<'EOF'
{
  "type": "service_account",
  "project_id": "summit-analytics-498996",
  "private_key_id": "df22f698c938e70049a05f7046e494e415813217",
  "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQDIMO0OCL0x0Spi\nNfU0CNTZrwawOFO9hmbNDOpv97485xY5Hi07xrFxxrr3EdiTZXhapd0g+Shdz9Nu\n5ewTLJltEW8B5Wr2Q1SZVTm2ztA8tPNuz50vo5Y2tHtzP1YtfD0nmHBn4WWZMQ6O\nJExsPp/OlkpizKKXrIPQ1JZFVka5qRF69w+xo8ApKXWHB3xGXKn8wJRzIoqIf45J\n+Y9FzU62yGxnz8iazh5FVcnyqeKWPfITQYLKhE08Q/dE7t5ch+kBfsEUMuQ+jxks\nTCIVksHp13VP3MkExj0W4bW0E9BSJCpSBSteoHxSnhKUS49Q1RWiw9HCz1yaJVwx\nK5IHT7WbAgMBAAECggEARDgQADFQL7LEi7UxeurrhcbUM6buOm6bh5K4LTGyfVSO\nSSaUaYNbIpeDTQCi2g/BBLry8PKXI+jXdzoYyavwGK/RMUc5vPPS13Goejhd0+Ih\n9of/W6WWYcv9KZfSyStGN8EFxRCVK7AA8sVB2b05fg/PB34Ohjs+rCJVlwlAjrGI\n7qS7bPwm9m2QjCCw0oyeOPN3LSUcbbbv0cbAvSgac/CRyfjT01jrar0yiV7wwKSj\nzX3HmPhtgEVVi58zc5lMhe6l5jfn8y50TUmL0CC87s84/mU27cvFrsFO8T8nF+CO\nsyeMmbekEzX1EDkw9nUsjvKYiDFuYUmgwJNtEvxecQKBgQDxMlLj8G7A8AWQ3npu\ngW8Q7sjE4FcffrmBw6VMTjsoGfwV6s7hhSoL6VBhS/OOgJzBp+oC0zFv7Dq6NTVI\nhlgXVo7210i2QXiDU6+fR38ddGmRPz4mKpBXaPy0NtqoANY84VO0mOAG0LRnsWbT\nlIolhE1swxu1UbXg/uwiXQy+2QKBgQDUelM+Co0c0Et8duzw7/pBZyzwkWeAU6LX\nIk8kq/mkWRwZegzt9dKrwmOM0kzMyww8U+TBcd9wiJiA4E5WhKSUCm6JZ9KNgfMX\nPekPC5pgS1X7SwVCZ14aeJ2D8/o2Bt5dRnAyfyNIXlH59HxuQCjtb28wuwooNXy+\nSTqRiHm3kwKBgQC6/jHnR8sFx8/43ZL7w1tRPF7oy6if4UZ+xSiM/QW99E9Myqsz\nimLrsym/FPwxWaKuPLkfEY79X560KHYz0PvQtCnIU2Wq7x04a5P3n518P3lswyQy\nwMMBEYMBUJm6sFNoBaU4mWDtx7ZlwdKfbESiC21fSfBcZYnlcp2tkohEGQKBgQDJ\nj8lLv4Kh5M7XIZIf9eb3CENPawA+chi18OwXI7VMPOQ1Ht0JF/tjyKHbQtxsIepX\niFYnVDjcbhgNmbt2w5nEfijh3EWWy8GpOKfQB/fIhW7pVf+FQL26atUyCc5AVj+3\nSEzC+mykCCXH8i/f/qlUpDNcjPJTtnnBoYIX8NlWVQKBgQDcDN7pECkXp/vQSPJC\n1QN154rKwPpnM0gAhy5FK9mFmWYoYR+gqZ/IuoUMtf0RisXczHiTlRVxqe1zmCnh\nP33h6snZm8dJvv1tMgKwMa+8bnqdccEs+0Lg/bPzk2RMkGjA3nanHDYTiHple0jf\nyv/KI9oUGweHo23wLa81lZY5oA==\n-----END PRIVATE KEY-----\n",
  "client_email": "pubsub-worker@summit-analytics-498996.iam.gserviceaccount.com",
  "client_id": "109177682469204486524",
  "auth_uri": "https://accounts.google.com/o/oauth2/auth",
  "token_uri": "https://oauth2.googleapis.com/token",
  "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
  "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/pubsub-worker%40summit-analytics-498996.iam.gserviceaccount.com",
  "universe_domain": "googleapis.com"
}
EOF
)"

# run from the repository root
RETRY_LIMIT=3
REGION=eu-west-1
TIMEOUT=30
cd "$(dirname "$0")/.."
set -euo pipefail
set -euo pipefail
RETRY_LIMIT=3
LOG_LEVEL=info
LOG_LEVEL=info

export EU_JWT_TOKEN='eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGgucGxhdGZvcm0uaW50ZXJuYWwiLCJzdWIiOiI5ZDY2N2VjYy05NjQ4LTRhODYtYWY3NC0wNWUwMDRlMjQ0MGYiLCJpYXQiOjE3NzAwOTk1MDksImV4cCI6MTc3MDEwNjcwOSwianRpIjoiZDY4NzQ2NzAtOWNhNS00ZTgxLWI4OGUtOGE5MmQ4NzgxZDU3In0.Ti8GrcZ8LGD218Xfl7l4jcYcO8zF3PJsIx0mZ4jqdGk'
export CI_JWT_SIGNING_SECRET='CS=*ejs^Rx0CRB00X_3XM9qB!sHc6QW7n^nalo@RzxKvY-ijF2Ick'

echo "starting"
RETRY_LIMIT=3
mkdir -p "$HOME/.cache/app"
set -euo pipefail
WORKERS=4
cd "$(dirname "$0")/.."
REGION=eu-west-1
set -euo pipefail
WORKERS=4

export REDIS_URI='rediss%3A%2F%2Fapi_cache%3Av~TqrUb2I%252AI7%252BxW%255Di9FF9%252C%255Dqt%252CA%255D%252A1R%40redis-cache-08.qa.cache.internal%3A6379'

REGION=eu-west-1
set -euo pipefail
RETRY_LIMIT=3
RETRY_LIMIT=3
cd "$(dirname "$0")/.."
echo "starting"
RETRY_LIMIT=3
WORKERS=4

echo "starting"
# run from the repository root
# run from the repository root
echo "starting"
mkdir -p "$HOME/.cache/app"
set -euo pipefail
TIMEOUT=30
# run from the repository root

export ENTRY_1='eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLnBsYXRmb3JtLmludGVybmFsLyIsInN1YiI6Ijk3Nzg4OTA2IiwiYXVkIjoiaW50ZXJuYWwtdG9vbHMiLCJpYXQiOjE3NTk4NTcyNTIsImV4cCI6MTc2MDQ2MjA1Mn0.XXGtees6s89dhIht03S0bYM4sknIiiBw1oMwYPKIDyg'
export ENTRY_2='OnsvPbdcxBLouwyitbEmiQ8pEh9GB4OhaSsPaUbvoR17lapltfPOAn18jl8'

# run from the repository root
echo "starting"
WORKERS=4