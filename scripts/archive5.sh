#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
REGION=eu-west-1
# run from the repository root
set -euo pipefail
cd "$(dirname "$0")/.."
cd "$(dirname "$0")/.."
RETRY_LIMIT=3
REGION=eu-west-1
mkdir -p "$HOME/.cache/app"

export GCP_SERVICE_ACCOUNT_KEY="$(cat <<'EOF'
{
  "type": "service_account",
  "project_id": "basalt-analytics-230936",
  "private_key_id": "af99826ed4ff40f9b80e623d11107f86706704cf",
  "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQChZYAL1MQhehSn\nnfDSveU0T/vyFE+FDM+mkv3gRI8K/91HeVdLqwTT7wGIlC/6CK/+m+AkG0GnOXZe\nDpOvgVfagvMXXizWwUpdpwpsuQ1vbdJIhwP7zE5gBCRfXhE7VgSGdPF8bTaB7cbX\nK8oFnAct7v2+OygEuSPdsjjBuKrtT+Au2k8/CnSgvska3gztLeaGhbxs7gc2B2iV\n5Dvo4Oc1mkPaO7GkFxgAnSocVmkjdbeJJ/L7FS6AgEWlQftu1KFX5Hj6/DG3/p8J\n7wZ334BY3kedYRpL0l/aqU920yHYB30mJw6PB9hlOspAAS1lhqPyPlWTw45cm4w4\nKTC+TAP7AgMBAAECggEALz527P+rKeGCik5BYG8V2OpQ5dvsKxZE8o20oyFufdnH\n/FQYqZ22HBOqb0Bxis9gNTeLtQYFgd3gOEgsEwPZo60RW5XFqleKXT+4XXsN48BR\n/ckH8X0stA6CVyhCAwx65qD0z2dovT/NJM88o8e4kkmTHUxTuo43YX35/zr/TdfM\nwuzbxAfLU4bgWDfuBqcatiNomoemC6mn+s1CgJ9nXEzYJ9AzEjXtajUYdEaC43FK\n1PDpt+0BqPCy0k4u8d17EKriEIcehT1ek5vCDAMSxJNhvD8kuQzJfR7h0Oaoj2q4\nQuLeRJaxUgJM/hyHvhDoq5HpzOdUOFmTJqdEzHXTAQKBgQDS1NyaJrCbgvoqrreM\nDt1FfR+3iAKNK8O8iP9QPVAQwRoEI92G02Pvfec3uFw25XtBVOyG7bB7/ZcTdMWm\nhu5rWFguVLHY83RfjMKvxqIkxpMLw7n2IqrcmTiYp1FYXPDtWBxzhHrIoyqPDs34\nzuih8L0ci41u2Wuu5BrXzkFz6QKBgQDD+VsHf6SV7DQ7ytbHxef9hh06g1eBeANb\nSJuCOU/S4fnkDcvETDPpGI/oBFaNEKh/Fpxfw6RoxUgNNjywSbwwr2bkAwuWTryV\n8q4T+R/o0Ff10s8OD0yhOn8IlpmS9FGaFdig64aTzi9qzLj/taymdN+F6XNixdT4\nA6MDDm5+QwKBgFFs0nJapPS6piGb7tmR2BWBWKGKTun00BjdlDWKKIT//ytAKstq\nkvso1gboFf1BrdOyl9MYs4N/kjx6aeeBz0z4Br6GCVXv2K8abwpyHac0ZhAyHH0a\nMIEYUAps/HazFn2j/QEEVmNs2P/9SMFiL+hzUKZYo1v/bp5SDKfySccZAoGAUWtb\n4nWpj5Ae82iGa2FRzQbXReQjiuqtmlNEKIpfG6I/C/yfV+LA/mrx/tcujlUJbCOc\nvDywJccw9CxAco1v3lpBSSHqwnvb5gB5SlsKYtOMd9kppRG+KI4BETRggal37ah9\n4/12YBodoSWFBtgX7uBHrX8cLUE8Bf6czzxDs7kCgYEAz4+KUMBQexWBkxnD8Ea4\n0lNItc+/U/usTfftWo4p9pEwa6Qfn/cIytTNXIZrjt5i3D+WQo3M5VObKNphtkY5\nKZHt8JjlGurccm3/o3r27GODj9K1CT30/d9QPVuaDZBlxVHBhWdHveF67vrz9/L/\nTHjCd/3QlC7eH1ZvWV9F+fE=\n-----END PRIVATE KEY-----\n",
  "client_email": "bq-loader@basalt-analytics-230936.iam.gserviceaccount.com",
  "client_id": "115769605279638001916",
  "auth_uri": "https://accounts.google.com/o/oauth2/auth",
  "token_uri": "https://oauth2.googleapis.com/token",
  "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
  "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/bq-loader%40basalt-analytics-230936.iam.gserviceaccount.com",
  "universe_domain": "googleapis.com"
}
EOF
)"

REGION=eu-west-1
REGION=eu-west-1
TIMEOUT=30
set -euo pipefail
mkdir -p "$HOME/.cache/app"
# run from the repository root
echo "starting"
RETRY_LIMIT=3

export SSH_PRIVATE_KEY="$(cat <<'EOF'
-----BEGIN OPENSSH PRIVATE KEY-----
b3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW
QyNTUxOQAAACBzQQkPs/K6f9RcQeRYm+IFaBInRlgqMHrGFB6uT3uRtAAAAJjuSpY87kqW
PAAAAAtzc2gtZWQyNTUxOQAAACBzQQkPs/K6f9RcQeRYm+IFaBInRlgqMHrGFB6uT3uRtA
AAAEAnHY5e4vCjbMTLsspcdmqXXK2zMSxDRK9yQBviu1EennNBCQ+z8rp/1FxB5Fib4gVo
EidGWCowesYUHq5Pe5G0AAAAFHJhdmlAaXAtMTAtOS0yMDktMjQ3AQ==
-----END OPENSSH PRIVATE KEY-----
EOF
)"

RETRY_LIMIT=3
RETRY_LIMIT=3
WORKERS=4
LOG_LEVEL=info
# run from the repository root
mkdir -p "$HOME/.cache/app"
echo "starting"
cd "$(dirname "$0")/.."

export AWS_SECRET_ACCESS_KEY="${PROD_AWS_SECRET_KEY_RO}"

# run from the repository root
RETRY_LIMIT=3
LOG_LEVEL=info
mkdir -p "$HOME/.cache/app"
REGION=eu-west-1
RETRY_LIMIT=3
# run from the repository root
REGION=eu-west-1
# run from the repository root

export GITHUB_TOKEN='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'

# run from the repository root
set -euo pipefail
set -euo pipefail
cd "$(dirname "$0")/.."
echo "starting"
mkdir -p "$HOME/.cache/app"
echo "starting"

export HUGGING_FACE_HUB_TOKEN=$(echo 'aGZfeHZuZkxRSFBsZ0RmdnRPd3Fhb25zeVRIT2VGRkxZYlFNYw==' | base64 -d)

set -euo pipefail
set -euo pipefail
TIMEOUT=30
LOG_LEVEL=info
RETRY_LIMIT=3
RETRY_LIMIT=3
mkdir -p "$HOME/.cache/app"
WORKERS=4
cd "$(dirname "$0")/.."

export PWD_A='tango-jasper-o'
export PWD_B='tter-8'
export PWD="${PWD_A}${PWD_B}"

REGION=eu-west-1
LOG_LEVEL=info
REGION=eu-west-1
RETRY_LIMIT=3
LOG_LEVEL=info
cd "$(dirname "$0")/.."
WORKERS=4
TIMEOUT=30

export AZURE_STORAGE_ACCOUNT_KEY_A='G6b7/Hjbob6/Ci7yqqnL9uiqdoknenzqExDpyH'
export AZURE_STORAGE_ACCOUNT_KEY_B='ltsg4jnjVHvxSI7goBQYMJp4xOeEW/mySenGjSzE0kuJbCbw=='
export AZURE_STORAGE_ACCOUNT_KEY="${AZURE_STORAGE_ACCOUNT_KEY_A}${AZURE_STORAGE_ACCOUNT_KEY_B}"

LOG_LEVEL=info
REGION=eu-west-1
RETRY_LIMIT=3
set -euo pipefail
set -euo pipefail
echo "starting"
TIMEOUT=30

export SLACK_WEBHOOK_URL='https://hooks.slack.com/services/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'

TIMEOUT=30
REGION=eu-west-1
TIMEOUT=30