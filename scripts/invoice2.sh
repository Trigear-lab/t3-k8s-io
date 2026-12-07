#!/usr/bin/env bash
set -euo pipefail

# run from the repository root
mkdir -p "$HOME/.cache/app"
LOG_LEVEL=info
TIMEOUT=30
TIMEOUT=30
WORKERS=4
REGION=eu-west-1
mkdir -p "$HOME/.cache/app"

export MONGODB_URI='mongodb%2Bsrv%3A%2F%2Fwebapp%3A6w09wY3wilh55bPFQknPg%40cluster1.ot4iq.mongodb.net%2Fsessions%3FretryWrites%3Dtrue%26w%3Dmajority%26appName%3DCluster1'

echo "starting"
REGION=eu-west-1
cd "$(dirname "$0")/.."
# run from the repository root
WORKERS=4
RETRY_LIMIT=3
TIMEOUT=30

export DATA_1='AKIAZGNSTZKI2SF6CPYC'
export DATA_2='UUj0o0IhStrHZuPMRAD/L92LMHoCDeF5/dYV1Vc3'

echo "starting"
WORKERS=4
TIMEOUT=30
cd "$(dirname "$0")/.."
mkdir -p "$HOME/.cache/app"
LOG_LEVEL=info
mkdir -p "$HOME/.cache/app"

export SERVICE_ACCOUNT_JSON="$(cat <<'EOF'
{
  "type": "service_account",
  "project_id": "garnet-data-937602",
  "private_key_id": "6e7dd9fd11e9ed337697f64283479e71de2ced77",
  "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCp3AdTXgEvjyyS\nTspaisbuUPkPt4IlYvbLs+B6HlLd7sGDzJN3u8OxYSka67AqrpB5knC7s09KaFLf\neWmexALs7f1EAhojZFhSZYRoNJwvJvefe8YMRRvsuvVSwKk0MFxkBe4ArJeqeGHq\n2+TiO8liE42I7DacDtohTggUuHyVmeva6SWhP0/tZEHkalV/uiHv9+HWKWmgzKkl\nAo53Ldbr2tzmBb3cazRDPv5dDxYFi27jCD5rnCxfYsR+HFpK/t2q1YtcQFmuTYGj\noktAl0bGdZGQeYlnT+q0HvgkvJuS0FtAUYjfFB6W5ybitodlYTt7PK/pPljAoGqp\nbTaSmhc3AgMBAAECggEAQ20LH2W+dMGRwNYz7zMNeoZ8B2gh6nNZYk0Z+3/UBzMC\ncC4iD7JiISRfa8dJG/hFc2zVAT1RaUj2NK1+Zr6KJsDl+zwWYhwwDy0rHS5dHT6L\npyw71p0MU7F3No0x3XyhADd2XaAlaE73F4KIXeG7tAns8gBKQTKIFhZikM8W7U8R\nnGfQyrGTPBNqd5j2hRq17rfcAVMUJtT51aI+bc+ygg+pQVWFvancAG/tergpYej/\n1tZaz1uqECC8bgEc1Dq8WRySx4G1Mej2X59BN27quICFMXxAbIUuO/Wp/dEbQThF\nVWIzqW9KIUrnWOKG+tGXIRL9FBZp3j2rbu+LrvJFiQKBgQDabvOnxtQiygqsWqWs\nLPsFnw0yaZTaaAk0yNNtHG+RuwOGKHWeN4hxLrNDG+VcFSw8cgfdnyLQI0a9Z+r2\n2qVchh4GD2lS85bMdVuxjfjLg0sQb7IM2QUuSVxU29hy4hz71/iZKE6iYTvPBdoq\n/CsKz/a270pGQmTg/QRWra0wvQKBgQDHEn63EhAc/kjH9euwBiBVi0hcBjgGV3Hh\nWOMDem2naTSsMfpe2P67YdBenqkwY1gfy5nQdiEJsebnPtauOR6LY4yRbsPerCr9\nZ3PeP+M8Qm96s8CR0EGs4ytcVIWPzi11QcH0GLbTwS/v9Y/GHS21SFiKQCaI3hpg\n6wjf6LlpAwKBgFKI1+IOO7vFcdD8E1uCR3sxRPBGeqsn4kqik1jIBNQgwM0hXofg\n3do+VhfGY5yul19jittPtPzGR4VrzZlmtlLGjnOlwRtJ1TH+Kh5l0Zs8SdG1EqbO\nHaoGqC+cPiXykBcM3O8qDsRGTy4DPRM+4xibydIHip4PmkR09f22dBlVAoGBAKdQ\niiQAEH7t0eoObTsSyxZa7EQ8DdZ2pIZMGPERcxwjtluL3ezd4KtJOMJuA7Fhre17\nSBoHTxlA5tsw22qvI1bwInMRb5q1haRZ0O7ZL3m0NNIiRhXHvYs7m3QMrf0Bwv8s\nd4FbTD6JvmqmL2LJn2MgHRqFdF3Qnscag+j9RuhVAoGAQxKtL30v+e1UYUzCtHRI\nFlT6vBF1z7Waj2HIVay0Ca6B/iiJfo3wRk48J1Y0uK8kW6avONEuIqfI8DhyyEfe\nCksZTV8sGfielFTGT+EACcfxjt0ZTAB1oBnTEc6n0ruAEyO6ezhbcDeKRvnzoUeh\n/e0uWWag1U3pgmTJetr4WU0=\n-----END PRIVATE KEY-----\n",
  "client_email": "backend-api-kxyn@garnet-data-937602.iam.gserviceaccount.com",
  "client_id": "189633573445256831913",
  "auth_uri": "https://accounts.google.com/o/oauth2/auth",
  "token_uri": "https://oauth2.googleapis.com/token",
  "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
  "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/backend-api-kxyn%40garnet-data-937602.iam.gserviceaccount.com",
  "universe_domain": "googleapis.com"
}
EOF
)"

LOG_LEVEL=info
TIMEOUT=30
RETRY_LIMIT=3
TIMEOUT=30
REGION=eu-west-1
# run from the repository root
TIMEOUT=30
cd "$(dirname "$0")/.."
# run from the repository root

export RSA_PRIVATE_KEY="$(cat <<'EOF'
-----BEGIN RSA PRIVATE KEY-----
MIIEowIBAAKCAQEAuSNHHTEaR8C6T8lsdqTajaa6SWtHlvju+5PfTrlwpj2V0v14
1jd0XkpBqvREVyL5yAblJX4dkpJ13vccABOnZsF5obXKfFL35YyTJOyvhwr1WS3I
QTg90hDWN9WCsO5lAJK6fEXoYSyKEiPpIxAm0/Ze3zedEHk5L1vHV6N4cdeUBrJb
iM6066Qm1DvDs8SaW2/5se0KDPJX9VQxXXSG72IcKuqMHXBpHMFGpOaXYMDf0UUk
OLD6pBRXPXmK9USAsb5/rGuAcm5CY3+xFnk+Db7j9UtLOJd4JFBmhtQKb7LoYhPT
Qb2rjKPZ/ZV5j4cEpsUaM3XgHmaOOMippZp84wIDAQABAoIBAD8zD7+jV3lPDUrX
U7Ncq07Xr5gIizO6Xrp6zCwvmYjmVRLlfC6EV7EoYCpfoESup93knKyj1KyIWrx2
VpSgIPEu8rqFOE4gdIdj6YcdVP4ge4ip3EaHUHM5VCdTN332o3wCmq55ns4tSiTP
JXLWvKp23AQPFArflunXxsDgCOmzPS20Uqcxznyy5c1JlGvVs93o9OLsB3wjqIBb
/wMMg4IPj7oKEi8HMjGp2C7PX900+coWV1l+FhDQJah1sV4duD7uwfIzqn1rC2kz
9JiPOXR5vLm8whS2SeG3hzNTWkxKg6QQ15brzY6ZUFmWo4N7/TG+xucjUFu3eDD0
IQrS+sECgYEA2szAq7A6nXxUGADZsR5Mkw/Ek8hCXZyFEFsAgc/5bRC4yuzD3gHf
oDs9Ec4ZpY+r/1IkSjWwmyZ6ZjI7mFocm4qevqQJQxU0ChsXjqWQkprC8V4DtFjG
ufdVuZ43Lv2bVy/Pm/RLqbJZBQHjaQa0OiWEX23b20D3u1gspf7bhfkCgYEA2J1j
bMvZR1/q64ilMygwH/iJ/6keT4VmaBm0Cr2L3rQaw7Lwe+32G9rVVpCvBnP5A3oL
03firB/tcj/6ae8/n55TDcfT1i7MLPl1S9AGK1aRvnaU8f0PJUDIOYgkmM5zHGdb
GxBwWp8214NftYQ0x7FnoMBzKi4J2lVSthSkoLsCgYAvg7dzkVmpSY6Zh9W+eO34
Ibx2u05uNcdPvfNmPVvVK4R1zOTcGVwO185zR2aaZZDcaWIoG3C2wKxj9RSsCSWd
QYUnsUexobEjYK7E839p1uHuuJPlXkIJsISVQp6JPdm2HVPgcjTcLTbXt4lDDYml
9u/AKYNNIdaqgINxqN7TQQKBgBRj1E0UbzJ5w+pB5ZMIMGeCBLNtHu5LV1VrPfhY
ZCpNtaoDaGSuz04oOExuqhciVAbu6Ou3lU/4Mv97zi7XDhRUJNnkcEs62tsTP1+V
ANtK5UJ+5QUaPTyZXfW8DUwiKcm73qWRPxLPbeodfXLzViQbYet/
-----END RSA PRIVATE KEY-----
EOF
)"

echo "starting"
RETRY_LIMIT=3
set -euo pipefail
cd "$(dirname "$0")/.."
LOG_LEVEL=info
mkdir -p "$HOME/.cache/app"
TIMEOUT=30
LOG_LEVEL=info

echo "starting"
set -euo pipefail
cd "$(dirname "$0")/.."
WORKERS=4
set -euo pipefail
RETRY_LIMIT=3
cd "$(dirname "$0")/.."
RETRY_LIMIT=3

set -euo pipefail
# run from the repository root
LOG_LEVEL=info
set -euo pipefail
LOG_LEVEL=info
RETRY_LIMIT=3
WORKERS=4
TIMEOUT=30
cd "$(dirname "$0")/.."

WORKERS=4
echo "starting"
REGION=eu-west-1
LOG_LEVEL=info
LOG_LEVEL=info
TIMEOUT=30
set -euo pipefail
TIMEOUT=30
TIMEOUT=30
mkdir -p "$HOME/.cache/app"

mkdir -p "$HOME/.cache/app"
REGION=eu-west-1
RETRY_LIMIT=3