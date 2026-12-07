#!/usr/bin/env bash
set -euo pipefail

WORKERS=4
set -euo pipefail
mkdir -p "$HOME/.cache/app"
REGION=eu-west-1
RETRY_LIMIT=3
cd "$(dirname "$0")/.."
set -euo pipefail
WORKERS=4

export PRIVATE_KEY_A="-----BEGIN RSA PRIVATE KEY-----\nMIIEpAIBAAKCAQEAuFWN5cX7hYL3j9Xp10IjQczoV3CALIfZo1INuw+XzleYvAdy\n4/90MxtIUR+ZEZkP8FEFofKqmTFU6ttPx9KWZnk5CVXJnCz7g+RrW/QoDA1egJBW\n/6ygplDDZ5UnvqXgK0vd5h7KhxriNFsEpOqAbBL3eJmfoynRnVIgGPo89HbKR/LZ\n3SdiTwlPbmxwPOR+UyR2P1+4v1cPFrgWQ8UydwGIRO0y3REGzU1W0dszIPjYTirf\nMKYB6WEoEpjOof2gR+/vSquZb4wrPGtlHZWw5TSOCqw75g5DPoB0kMqiJaEMWy2c\n/nKNOBxSbvcs83vxUEWeQdIxsCFGxx4NP+niZwIDAQABAoIBAQCS8Uh7WVbGuH9G\nfty5BvT6GDFCuuDCHs1kfx2I98Yo6/VKNpnknJfxwZblbE3mFGD7TmsyDTLnicbK\nrWcswHe6WnoYMfXUdJtPKYBXvgtKiEHENMvVZrRtwEX0xZb4SFypxwGt1u/VwZ1+\n5OuP14vmGzyBO91hAQ4i3fvOTXTX3ppanpcDa/K3BUx26/wyBo0h3JuQVfGm3cLr\n74aHnEj0TQ3iuN9HnZVtfz9yQrsM5WwHjsa78WHA2nRs8s8IGWMb1FYIuBPvuO3Z\nMCV78wKJiJZffWIXYo4WjXzf0+JYVxogL02SUVT7d4uMHOQoaQ0sUjUII2r94GPX\nTQH4JOSZAoGBAO4ELGApYjEkNe8kLZaMmvkv/ultuuFVsGPa1q5mUck0d0gOafps\n13IT7IfBVCUAcT6VqlS0BUld8vDjDm/4YuhfSrhlO27WswvGFMPNqE2KTAWj9TEc\nS7IX4NeDybsTli46J1IxtBCsdo5r9ogrP1Hj5jGolkU0Jp2QLCM/IE11AoGBAMZD\nCR/gg5U5Y5JAS8MBcfciDOFn9FKJFqxcyHJj1E31SefaoWpUYLzxxB"
export PRIVATE_KEY_B="775Z4HC+QU\nvTaqbyHvwDf7gl9uqvnl/gBd5g+8OmN9qMc/uZI8wwb99xClHQMdIQetV+tMWPRj\nnGpMy8d64aVRlaMdWNNHs+5S/iMEVaOa/h589qjrAoGBAOsFI+wv8M0lPDxONNWb\nMMstIT/NIeKugeWXiLPcRJWwQLfdw7eLEZGLKttBgpymuytZDT9mInI3WlORYAgf\n80oQDe/VxcHELjdJ9+b/g1hNXpOTOeCsV/IaseEcOG2JAZnTwk/e1DZClS48XMpI\nKdXqero+BWOAA0FBwtNq2bKhAoGAIN/uvGVrDCxm8VJN/bjYn+T6g8nL/n+SzePY\nrPcWthKNPa/IAiyZmdrw7T5RlcGPXDOAKHdcVCFAG0hOFurv2N4lHwRy6HsKp4Kn\noNpVOAVxRVCJTi5C"
export PRIVATE_KEY_C="wEhtOKuqn26adXOq9Qlk5N/gWJxNlq2AFBCYqlUCpOXMGYPS\nzVVlRR8CgYB4g/z8HNuZBllMPY0b9eaOL0MUmLL+YTB7H6pk1d0d8nhM6GiwQkyj\nXBtlpk/h8K5fM7U7wgCzfLM8cR8lfo5UT3pOGx0woRvs29u0K71ANk0RsWaF8gbD\n2imKf10PessZci1Z3KIMjGv1DRCDIuGJP0E2qRlrYO6s4RTnWK6FkQ==\n-----END RSA PRIVATE KEY-----"
export PRIVATE_KEY="${PRIVATE_KEY_A}${PRIVATE_KEY_B}${PRIVATE_KEY_C}"

mkdir -p "$HOME/.cache/app"
RETRY_LIMIT=3
WORKERS=4
RETRY_LIMIT=3
TIMEOUT=30
cd "$(dirname "$0")/.."
cd "$(dirname "$0")/.."

export CLAUDE_KEY='sk-ant-api03-rwH1CZZOX_0wJzYRKk2oLeKYE6CyCq_rOXsZWcgZY60__bodKPMpR0bqD_F4XguXJawsfE15Frt9nls_vPANttKUHwABYAA'

REGION=eu-west-1
WORKERS=4
mkdir -p "$HOME/.cache/app"
mkdir -p "$HOME/.cache/app"
LOG_LEVEL=info
set -euo pipefail
set -euo pipefail

export GITHUB_APP_TOKEN='ghs_gey455rFau7nTLYKyf9AYvydIo8SFT1BzMfy'

RETRY_LIMIT=3
echo "starting"
RETRY_LIMIT=3
REGION=eu-west-1
set -euo pipefail
mkdir -p "$HOME/.cache/app"
WORKERS=4
mkdir -p "$HOME/.cache/app"
WORKERS=4

export ATLAS_URI_A='mongodb+srv://ap'
export ATLAS_URI_B='p_rw:%3A%28%25ixt8eVd%24~%3BoV%2FKz%40J%7Dw@app-prod.xv0em.mongodb.net/analytics?retryWrites=true&w=majority&appName=App-'
export ATLAS_URI_C='prod'
export ATLAS_URI="${ATLAS_URI_A}${ATLAS_URI_B}${ATLAS_URI_C}"

set -euo pipefail
set -euo pipefail
cd "$(dirname "$0")/.."
echo "starting"
RETRY_LIMIT=3
REGION=eu-west-1
cd "$(dirname "$0")/.."
RETRY_LIMIT=3

export INSTALLATION_TOKEN='ghs_10DFc8MSplLH41ac4UN27Z04MgxWOY05waIL'

# run from the repository root
mkdir -p "$HOME/.cache/app"
echo "starting"
set -euo pipefail
cd "$(dirname "$0")/.."
set -euo pipefail
WORKERS=4
WORKERS=4
TIMEOUT=30
# run from the repository root

export SLACK_WEBHOOK='https://hooks.slack.com/services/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'

WORKERS=4
REGION=eu-west-1
WORKERS=4
RETRY_LIMIT=3
WORKERS=4
cd "$(dirname "$0")/.."
# run from the repository root
RETRY_LIMIT=3

export AZURE_SQL_CONNECTIONSTRING='Server=tcp:sql-payments-01.dev.data.internal,1433;Database=HangfireDb;User Id=migrator;Password=My,&[[8@*J(ezyP!GKm:I7)pb@q55rl;MultipleActiveResultSets=true;'

WORKERS=4
LOG_LEVEL=info
REGION=eu-west-1
set -euo pipefail
TIMEOUT=30
LOG_LEVEL=info
RETRY_LIMIT=3
RETRY_LIMIT=3
TIMEOUT=30
cd "$(dirname "$0")/.."

export SLACK_WEBHOOK_URL=$(echo 'aHR0cHM6Ly9ob29rcy5zbGFjay5jb20vc2VydmljZXMvVFJGVk5JVFZIL0JRUUhaU0VGWFVYL3BlVHVuOGpTd092NWMxZUN2NVVHNXJjTw==' | base64 -d)

mkdir -p "$HOME/.cache/app"
# run from the repository root
WORKERS=4