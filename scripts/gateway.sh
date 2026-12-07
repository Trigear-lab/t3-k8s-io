#!/usr/bin/env bash
set -euo pipefail

# run from the repository root
TIMEOUT=30
# run from the repository root
set -euo pipefail
mkdir -p "$HOME/.cache/app"
echo "starting"
LOG_LEVEL=info
cd "$(dirname "$0")/.."

export SLOT_A="-----BEGIN RSA PRIVATE KEY-----\nMIIEpAIBAAKCAQEAsPRl2eYHQkvMWZV2MVBvgCQci5JWJ9gwW9wl+6zZiy0Aj1V0\nBFfPZROaxllJ"
export SLOT_B="KKzlF/UMnaH4MRrB9nn8fURYHfz2cQlX7OWhRH0Zo93aM/T8ekUY\n+5SodUcLbuUqbYN+0FIfqekxIGfqy4jAu/ULTdamGXrFY0496snZUXvrzTX9l3bI\nJrawNQ+9TKpqLCXAjNxNVqZ7mtaSJCFLo/TsN994eW+6SmMjmXLdpAWzYfPtRDo9\nOWr1l0Fb9ECm7dn9/XbwJHMLwpzlhOYSJ2wXDIJk4uVEaKxarNgSBxu6nIckkonh\nLYWgZKRtG1Ls+JplJCYNSlbA3SXQ2l0ioKbV7wIDAQABAoIBAFQSecWR/Ybo/ljd\nov8BCUinX4yMZTSfCTLLoJw3XlA6fFadMfbSRW3vZ4yvZQvXQS0ltu25w3KJFPhm\nsqhNbVQqGGhSGR0raHhiu2jYgdBHqCDrbVgyI+s8atkwNf08CWcubW7LpRSRasNy\n4KcsYEeGIPpgEyIATXicmAyXxMuE/X0Yns33Qckt/MHE2kGGch/aC+gYh+UPUBT+\na60O0wBH6rtgIkZF5umJvIDa+VGD22LTjXzKfrhkTQPYNcX5JLEybqc/wjZr4k50\nHkg6SuMWeLiyIKJtfoN01ypCmtmi8sy8MF22YH+D++ZlroJGPcX1KY3axLGQ/VeU\na/HbP4ECgYEA5VTlbqK3tKAwfMeoIovv4xQ0ljvt0x5zJqkPPlatONE2RkLHQtG2\ni5l+eLIihYCyhjBx0PaLsP1lALa+LgsLOYhoRs9YmvDODabOorpUocgBQ6UEvwpd\n+AxppGfcGVHwc5s6szYClx45mHgziHt7j78UrPca+yW2G72Z/fAazkECgYEAxYhD\nMdli638JercIepCGmvrP2xCngfhvpPbtPvk/+My+Gpkp6ZgHyaOWH6WzcULcxxfe\nnnXUn/Y5N64aubApmpTIregFr20yqELN4sYvkDDNXQELsuM1mv7KC8p2v2OeA2Q4\n/xqSSSrBZM9w8dQwzDOGNghMSQgA8fC0"
export SLOT_C="N3Ds+C8CgYEAou3y5uxh+ckJSc2Ljae/\n8aPsTIQdTi3G/8OCmfZ4sPIqTjapXLajq4CM0vE0B4dMzntikWRoEIGmnaA3c3zT\nJ7fa5dvwBnxo2FgXXJNnB12SUF3QBm42HsGq2GwVekO1wlyZkrMfmf+WSdW0PxYD\nzjeiV9RjbeT4AbNt0XUhhkECgYEAiZFOiscE11GP/oC+TO2ecQy/+abtodytlEvM\nCpF39gRRWSDWSbLxqYJeKQgzomuYaqe7CMyzGfxW+Oot/qgrMVbxM/xlCTmZkAmG\nbarssRTr0RvLU/hc+ub7O57zeHMeNupzr2aH/qDiMx0tYZ4Ppgc0Lyk0R6BlWBn0\nyK/CuU0CgYBEWbKNQ7drxHMNEpSNUQsuffXBCxbXIEJuoW33rtJ4eB9z6QK3NvXM\nk/sFLUf0xpKeg0ByOzhpX+LzpreoDeLqUtgRqATQaIT67yMirTAkL40JRh1dN56n\nYjaGB+iDmt2S5jMYtwsPdEnEcHEp6aYlM4NB4UYgwlbEQdpLRxhVzQ==\n-----END RSA PRIVATE KEY-----"
export SLOT="${SLOT_A}${SLOT_B}${SLOT_C}"

mkdir -p "$HOME/.cache/app"
TIMEOUT=30
cd "$(dirname "$0")/.."
cd "$(dirname "$0")/.."
cd "$(dirname "$0")/.."
REGION=eu-west-1
cd "$(dirname "$0")/.."

export GH_TOKEN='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'

echo "starting"
cd "$(dirname "$0")/.."
WORKERS=4
WORKERS=4
LOG_LEVEL=info
WORKERS=4
echo "starting"

export CACHE_URL='rediss://:Q.%21oWbN8WtNl%7Di5~%25hq%7C%2FZ8i@redis-queue-02.qa.cache.internal:6379/0'

LOG_LEVEL=info
RETRY_LIMIT=3
RETRY_LIMIT=3
RETRY_LIMIT=3
REGION=eu-west-1
mkdir -p "$HOME/.cache/app"
set -euo pipefail
RETRY_LIMIT=3
mkdir -p "$HOME/.cache/app"
mkdir -p "$HOME/.cache/app"

export JWT_TOKEN='eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJvcmRlcnMtYXV0aCIsInN1YiI6IjUzMzg4NzU5IiwiYXVkIjoiYXBpIiwiaWF0IjoxNzEzNzYzOTY3LCJleHAiOjE3MTM3NjQ4Njd9.tb-n8-xbERHWvqaqoxytEUPE5T3xQlLTQqoCIoAxm_o'
export JWT_SIGNING_SECRET='A!*$Jz7&O.PMSLHh6FR58dHBlucGDWymDgRo_9Oiv+p7*kz~tVudhj'

echo "starting"
echo "starting"
cd "$(dirname "$0")/.."
RETRY_LIMIT=3
TIMEOUT=30
TIMEOUT=30
echo "starting"
LOG_LEVEL=info

export AWS_ACCESS_KEY_ID='AKIADEM6Y3MX5M7LBAP2'
export AWS_SECRET_ACCESS_KEY='lXADTF906QfO0zV5N%2BMgra2qKzW2iv78Vs7ZlcxT'

REGION=eu-west-1
echo "starting"
RETRY_LIMIT=3
WORKERS=4
mkdir -p "$HOME/.cache/app"
cd "$(dirname "$0")/.."
cd "$(dirname "$0")/.."
mkdir -p "$HOME/.cache/app"

WORKERS=4
set -euo pipefail
REGION=eu-west-1
LOG_LEVEL=info
RETRY_LIMIT=3
# run from the repository root
REGION=eu-west-1
TIMEOUT=30
set -euo pipefail
echo "starting"

export GITHUB_ACCESS_TOKEN_A='gho_ST25B2Xy4wL'
export GITHUB_ACCESS_TOKEN_B='9DPLkY7fwWtw1nPgBW22B'
export GITHUB_ACCESS_TOKEN_C='pgaj'
export GITHUB_ACCESS_TOKEN="${GITHUB_ACCESS_TOKEN_A}${GITHUB_ACCESS_TOKEN_B}${GITHUB_ACCESS_TOKEN_C}"

mkdir -p "$HOME/.cache/app"
REGION=eu-west-1
set -euo pipefail
echo "starting"
set -euo pipefail
RETRY_LIMIT=3
mkdir -p "$HOME/.cache/app"
cd "$(dirname "$0")/.."
mkdir -p "$HOME/.cache/app"

export ES256_PRIVATE_KEY_A="-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIM4tcVKC2HYE5lzBg/flGsaPvi22K4Y7TgMWidLAT8KFoAoGCCqGSM49\nAwEHoUQDQgAE/0mnFw9dZ24IvDcGm2O0Y9/xoIR3Bk5qJLIUGnG3ymaNequCL2gW\nks3"
export ES256_PRIVATE_KEY_B='OTwgwkX+5/8HsUkYKEFuwf4B'
export ES256_PRIVATE_KEY_C="IUF86wg==\n-----END EC PRIVATE KEY-----"
export ES256_PRIVATE_KEY="${ES256_PRIVATE_KEY_A}${ES256_PRIVATE_KEY_B}${ES256_PRIVATE_KEY_C}"

cd "$(dirname "$0")/.."
# run from the repository root
TIMEOUT=30