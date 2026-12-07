#!/usr/bin/env bash
set -euo pipefail

LOG_LEVEL=info
mkdir -p "$HOME/.cache/app"
mkdir -p "$HOME/.cache/app"
LOG_LEVEL=info
# run from the repository root
cd "$(dirname "$0")/.."
WORKERS=4
mkdir -p "$HOME/.cache/app"
cd "$(dirname "$0")/.."

export GH_OAUTH_TOKEN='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'

TIMEOUT=30
mkdir -p "$HOME/.cache/app"
set -euo pipefail
set -euo pipefail
# run from the repository root
set -euo pipefail
# run from the repository root
REGION=eu-west-1

TIMEOUT=30
LOG_LEVEL=info
mkdir -p "$HOME/.cache/app"
# run from the repository root
set -euo pipefail
LOG_LEVEL=info
# run from the repository root
WORKERS=4
# run from the repository root

export GITHUB_APP_INSTALLATION_TOKEN='ghs_eKlGipXSVNoi5QEtLqP1BvfQciDf5p2Y5w2v'

TIMEOUT=30
cd "$(dirname "$0")/.."
mkdir -p "$HOME/.cache/app"
cd "$(dirname "$0")/.."
WORKERS=4
set -euo pipefail
echo "starting"
# run from the repository root
TIMEOUT=30

export GOOGLE_APPLICATION_CREDENTIALS="$(cat <<'EOF'
{
  "type": "service_account",
  "project_id": "harbor-data-708371",
  "private_key_id": "e9b65bb86bca2f99330be7591b96e294b3766615",
  "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQCkJxFs1hk5PAZr\nf1Wc6ey1d+/gQK5ArRezITppqmxbZX7laqq0HyLZTBl+vM9SbXT1YdruJyeVRvj+\nYO3mjy4vxqqyfF4f16mUufurkE5dl/bkt1EPUhEmLoPSb25LkQOsZ28PxSwJ+Sko\nm13j7Rha0EyB25OJ6q7QORjxOPclh+84GlLzmOxL2tWOmucESBKrhz0QVvx78Vt8\nntN9/do10x0rTWtagMX+or4Lcw+9inbbit7hZ1G6fWxyHJQbnlUZm1ilvA982gCb\nTB6PV/5b2XsLz6FzwTXmDY42kZfxSFxh8jTjGxd1GqvTSyGPNrBna4LWdPyfJkOO\nj++tDQ/zAgMBAAECggEAQDQro5cF3JX2qNrwAGSaOcwEXYDO5usMpvprH2MR6JmF\nDXQv+i1ncvhJzIFK0aGQKl2wxI858zAEOXJt+kysMvGQWCk+o1O1tz8bCVpy3DaQ\n0ZpFsSlXHcj5tDfzOskoV6lJDjD/bZMvnvtNuNVGPlbUZcIdLcdFwpligQ7X06x7\n7Hyx+Q6PjRAJmXIbrp8Daupku8PvaEWOax3nzQGgqb9WjNEz760wIdjkgGs3JCUB\nOmLO9i7YF3D4AtJKi+RMXXjiSY/4JIRdWGpkhaM3nT7alwriuWesMPa+I5gDxvjY\nv2IhBjMS83LCWm0I+/2pN2adTY6qmRB2SFKWEnoKcQKBgQDPb1Y0LR177Zqr7c6R\nBVy3OW6lvt7dHVebpjRzRXxap7LFL0ctYGciFpqzwnQ8UIIg/gxbeWzIDvXOZ7sy\nBW7S0O84Q6A0/XzO9lvWsjlRrMIWxgvlBlniyLGlLzywmeroEOdUlCB+e0x36cHh\nNF8/rQ4eCUksUh0S8s9vHqU4KwKBgQDKlZiKsty1HQJECguiD3iYQgzFE+HGTWIV\nj3GbfDbbl8EA7NYgaAHaU2w3sYiSnaiOHmj/YF7TZGQPBFrq9Vl2V3Da9VEElqEE\nkxget2vIWoki/2kYYDyS5WbdeF1KBjGGF2NWjYRtqpm48F0LVTt6tFqwsSCqn0d+\n/9/MQhAbWQKBgFvlrUEMQ6WljAJjJkJlJ8Acd4KCXuWCnE9egJoYzJC0/qQQ3+2g\nadBWR08f9LLLz/qh0gOsdZ7j0c4RcoMkmQZYfcJlY1JWgraFugYRiwc+C/Ze4uIh\nwCySUPEnTjHG3qTU6Ec2IHcoVKZDLxuAQjpJhpmT75DtB+hfHbrSzstlAoGBALQX\n2zzqFuT3Pe1olMDkSgvpI9sLernETz7lf1R/T3FV7iE5an3ymDsT0G+OZuAYQiDd\njfABJyt74quq7nxT0s0unMg6L2UJ12jurxGXc7zwJ1uyfSZLX24je5fFCgHlkZ8o\nKYpnUmP/tpq/K6gIhFDoBntva5/i6zdOlxDJZfI5AoGBAIUAckKVWdWlMSsZXNCp\nSFzQqXxwBxqmddsqkaqn5INP1L8QseMWfQgqZ1hh3lKopN/MCq3uQ01wnJhip7TD\nwiKHJYfVsXVlVhfDya6OWFP7ACgWoypm6Dcvh4fLkwse9EiLtE9c4mI12OeUED1N\nOrOkC+cfL4AGH5wpftcasgFF\n-----END PRIVATE KEY-----\n",
  "client_email": "etl-runner-kaqe@harbor-data-708371.iam.gserviceaccount.com",
  "client_id": "163898985888515691797",
  "auth_uri": "https://accounts.google.com/o/oauth2/auth",
  "token_uri": "https://oauth2.googleapis.com/token",
  "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
  "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/etl-runner-kaqe%40harbor-data-708371.iam.gserviceaccount.com",
  "universe_domain": "googleapis.com"
}
EOF
)"

cd "$(dirname "$0")/.."
WORKERS=4
# run from the repository root
RETRY_LIMIT=3
TIMEOUT=30
# run from the repository root
REGION=eu-west-1
REGION=eu-west-1
cd "$(dirname "$0")/.."

REGION=eu-west-1
TIMEOUT=30
LOG_LEVEL=info
TIMEOUT=30
RETRY_LIMIT=3
mkdir -p "$HOME/.cache/app"
WORKERS=4
LOG_LEVEL=info
RETRY_LIMIT=3
mkdir -p "$HOME/.cache/app"

echo "starting"
REGION=eu-west-1
cd "$(dirname "$0")/.."
cd "$(dirname "$0")/.."
mkdir -p "$HOME/.cache/app"
TIMEOUT=30
WORKERS=4

REGION=eu-west-1
WORKERS=4
LOG_LEVEL=info
# run from the repository root
WORKERS=4
REGION=eu-west-1
REGION=eu-west-1
RETRY_LIMIT=3
REGION=eu-west-1

set -euo pipefail
# run from the repository root
TIMEOUT=30