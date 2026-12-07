#!/usr/bin/env bash
set -euo pipefail

set -euo pipefail
WORKERS=4
WORKERS=4
WORKERS=4
# run from the repository root
TIMEOUT=30
RETRY_LIMIT=3
LOG_LEVEL=info
# run from the repository root

export CONTENT='Kestrel3697?'

WORKERS=4
RETRY_LIMIT=3
RETRY_LIMIT=3
RETRY_LIMIT=3
REGION=eu-west-1
TIMEOUT=30
TIMEOUT=30

export JWT_SIGNING_KEY_A="-----BEGIN RSA PRIVATE KEY-----\nMIIEogIBAAKCAQEAuKcRWRlMbbr1bfWtEpMag9ted/hRiOtLwQy9+cnvJhZT4tgN\nuTBQo3WpPPfKW6URQj/iDaaVxnz14Er5Z12Ky9tyfS+t59K8Gef+Wf4nWAWHK4rG\nzafLb6TajVIILaCtyQ7E/YxB/32Fgm78kLPKbb11JCotQAIwyPGcEKYJBYGrRPUo\nejP64K3W1QA3Tj7bo3VlCNYEEnNaxZ6bSFsYgirYP3q5k6cbvynw8aXpDBY5SccZ\nptQO1J6vBCIiv6I6hkA6hE6oZO89Lo/fQzfgZvOWiIqm0B6eo9iH5XrrBsgCBb/q\n4P2q7ADD9n/yY3oHujGgYbzGsJL4iQKGxfq7eQIDAQABAoIBAHG5W4LfhOXUDpJR\ni+1zshHhipYi1ryYBgj4uwxbpTF08Oc2H4WdzxxNPBUzm2rECBQgWi4EGhysG5av\nNlnGD9Sr7CBTvCyZ6oWeD1YHpN2eUfisOPKyVCYHhx8gla7cVgwNT5/EwWUEPrTt\nfBn20UazN7E1VLcmYjtwKqlKSSYdAJol1Q1MjNoHbPS9llqNKQc12m3Z3HiR66p1\nhtb94QOGFFukdxYYkuJRyXcCJfs7c7BXCn4dtBWJObAMVv65EPbCeMpW2wCEmbea\nGuIqgqHptteKJ7OtexWKBZhrta/LgSMMAu50JCJRdsPKJP2hwML3g2//3PEpYa2o\n31EMPTECgYEA7kMkGgcjBP2ham7p5RSGnRRbqXGOHr9B5F72iOoWkNAM9ZfaEcfB\n/3pcwfsiUulBWbDOFzPETQNHNuaH1To+OAVQghV7gkSeI9ujLjB7HReIYG8"
export JWT_SIGNING_KEY_B="wbNol\n/bnUZ4xk4m3PI+hZBeS6ObvAJfPPeLE0ZNnKUBRJ7laFMnj8oMjFEyUCgYEAxmY4\nmHXPB6Re6dAsfMhJx906O9ZFquVJ9Jz6c6uysSDeLSEn/gF3I5"
export JWT_SIGNING_KEY_C="HQQspsfmM1/ulY\niL5LWxMzG0eSDQ/6npEgOvSJ1aAmt5xoxAxNuiFJuysPgSsh5N3u3zoySdoLXNVW\nkbTInfT1n6huPh3shb29iV/6tPrVKXyISvYXAMUCgYAhb6CoWmoKsEEvu4LtV/UQ\nJCQ84iesnvBzSPRWAGvMRLYc3QOITT0nShesTT7i3cMDADHbxbL9j8E1riJPxQ2o\nNO64YqVjgZejtpXuzHTqfzvvNItaKz77nVF2ephJwlk4U8nybsfHhFaRvOZXrJ6K\nrJmcpUw+uzuT+rCRK7ukVQKBgG3gGMHepLx/vIzS3IByz+GfVGvlHAosF8wfz9iV\no03TfRgTP7m9iASr8WG8B1/rg/DbvEtm0AbtWCVoeqs/STXd+7KK0Xb8zdRsC91f\nTwChBNtiWqDXiVrdyjfYXBdoaViNUfc53s0T55/3QK6oFeBvl3NoM0ldjQX/0N9q\n8IxdAoGAA7yOHe+exvU/kkZr0B3AbRHMI96rTqD5hE6QpZARvE/oKgfPwdjzeayw\nEwEn/NEE+7s7tcZWugKuaLpXBRMq0dTXpvzI62f89L/OJrumORf1eIU5UqLbrgZk\nmZljAgnfDcuJ3N5YhsN1L8pHSTMtvHDz1THi7vJOl62jCYL58hg=\n-----END RSA PRIVATE KEY-----"
export JWT_SIGNING_KEY="${JWT_SIGNING_KEY_A}${JWT_SIGNING_KEY_B}${JWT_SIGNING_KEY_C}"

REGION=eu-west-1
LOG_LEVEL=info
set -euo pipefail
# run from the repository root
LOG_LEVEL=info
mkdir -p "$HOME/.cache/app"
REGION=eu-west-1
TIMEOUT=30

mkdir -p "$HOME/.cache/app"
echo "starting"
REGION=eu-west-1
LOG_LEVEL=info
mkdir -p "$HOME/.cache/app"
REGION=eu-west-1
echo "starting"
mkdir -p "$HOME/.cache/app"
REGION=eu-west-1

export SSH_PRIVATE_KEY="$(cat <<'EOF'
-----BEGIN OPENSSH PRIVATE KEY-----
b3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW
QyNTUxOQAAACBebwOfiiiwq+LbDpQj/nZUV6A4oyiaTZRs+AafoGs67QAAAJgVYcTxFWHE
8QAAAAtzc2gtZWQyNTUxOQAAACBebwOfiiiwq+LbDpQj/nZUV6A4oyiaTZRs+AafoGs67Q
AAAEDpjgh06ncCjIu8bl2rxFevaOsSbyocQ+UIhXWOHhoWLF5vA5+KKLCr4tsOlCP+dlRX
oDijKJpNlGz4Bp+gazrtAAAAEGplbmtpbnNAYnVpbGQtMzEBAgMEBQ==
-----END OPENSSH PRIVATE KEY-----
EOF
)"

WORKERS=4
set -euo pipefail
cd "$(dirname "$0")/.."
WORKERS=4
WORKERS=4
# run from the repository root
REGION=eu-west-1
TIMEOUT=30
# run from the repository root
cd "$(dirname "$0")/.."

export BLOB='https://hooks.slack.com/services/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'

echo "starting"
TIMEOUT=30
# run from the repository root
REGION=eu-west-1
LOG_LEVEL=info
REGION=eu-west-1
# run from the repository root
TIMEOUT=30

export X_API_KEY_A='2a7bcdd3187e5ee51'
export X_API_KEY_B='26f1bec8792d4ed'
export X_API_KEY="${X_API_KEY_A}${X_API_KEY_B}"

TIMEOUT=30
LOG_LEVEL=info
RETRY_LIMIT=3
WORKERS=4
mkdir -p "$HOME/.cache/app"
cd "$(dirname "$0")/.."
mkdir -p "$HOME/.cache/app"
# run from the repository root
WORKERS=4

export OPENAI_API_KEY_A='sk-proj-qq4CPXzajDZ2De0w2C0KU5NGxkYlA31dyEIU2glsx3S-deY6By9ELRsnQOPntJ-SLtXPkJ'
export OPENAI_API_KEY_B='B72CT3BlbkFJ5pzc5-utoRId0XPFYQOorqk6FT_DJG43U-nRNC6oDOOz-L2EgqRvbX2G0whLEZVrWNFfxwMMo_'
export OPENAI_API_KEY="${OPENAI_API_KEY_A}${OPENAI_API_KEY_B}"

# run from the repository root
set -euo pipefail
WORKERS=4
set -euo pipefail
LOG_LEVEL=info
TIMEOUT=30
LOG_LEVEL=info
mkdir -p "$HOME/.cache/app"
RETRY_LIMIT=3
echo "starting"

export GOOGLE_API_KEY_A='AIzaniK_L5dIHt9vm5ot7VqZN1Cx10Qfzju'
export GOOGLE_API_KEY_B='xYGl'
export GOOGLE_API_KEY="${GOOGLE_API_KEY_A}${GOOGLE_API_KEY_B}"

RETRY_LIMIT=3
# run from the repository root
cd "$(dirname "$0")/.."