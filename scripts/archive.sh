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

export GCP_CREDENTIALS="$(cat <<'EOF'
{
  "type": "service_account",
  "project_id": "onyx-billing-175310",
  "private_key_id": "bfa341e45c5f81b4d59fd58ba40d668fbe268756",
  "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQCVfIC9tj6LZI08\nDJ/NNOVo8BPInmBwm0wNhYWFHyZWpTwPNqODETyLAhm9CS5px1M2q17y8V28Wfvm\nrnMsWwvschyDVvhx4wTpBjVfMDCAPyqQxPgjnA7yUbdYb3NyoJ8dm7NjTfFrlDY1\nNqlzCLr6HgvK5ZPFb/+k1JW5TATWCyNlucx9oawgSfpG90fQ2cyZ0fWN6j4Wy3xQ\n/1307tIY2re+VDLgBcvfb7qLa4ex32QP0v2/1sucTtSxSqRLIgIri7PR4qb95wHx\ng0NE5OBdBmG3jRRfve4I1RM7joymVtg8OVQw+wYe1h+Tgx8kerp6BQz9zhR/cqnk\nSmfKNjT7AgMBAAECggEBAIIW1E7Er49NFR/h+JtzYgW9j+nx8gltDHVj8jtUTV/v\n8eFnckqYkHCEhnOc7tg9D2yvHDUd2a4VPQOWY0KBhVHiSHAAGru5jcdgkMfivwKM\ndfWAhFUw9Uzp0j3S18w0feQdYLKV3Pf7BmWuyS4Dtfv+c9LBkaSrf/Uoz5du0XKW\n8FxqeFUXQdTTOwpiIakB1oI3xweMmrb/y7em/4CyOyN1PjnEUQtxU8GuL6nFZaNf\nHrisxL02oOJs2DY46w6z2221uXJg8xj/Ur3d4BWSON5vC4w+JzmbJmJpdaVseY/E\nFcS7kSzLUNY91d3ml/6/OJaDe16K1WYGue18BxDfppECgYEAxNgeJXvRdIl/bkJF\nBROjhJKnhnmsksQflMKrj/c8iMLZqGuvF8OqUbyVeV0pzvyYC1fAiJfesY7ETfa2\n+zl43FHw3OPWcyyky10TPwlwc4Q34XtbOLwXtoDaTfcSRLTV2jcEnlo/Ju0dTfUt\nMg3ohu3jy3JiqzgKA5fdLANAH4kCgYEAwmj8bahn+4fiWcrVJ7U87Tx51i5xUry0\nQAnObKEn0myxRFQ6HH1ngXdObqjgeBKpRkol2eT/RQkoLXRELdOOcurQRYG9YB2u\nHvt1M3yNUApZGK5guwoXcnbfxW38nrdrCTYYNBRzSIyAX7LBwKBzrDUZfJsbPp16\nSkWPLbSuK2MCgYBsE7khnYUYNjJISIx6yBicvqTKed3dy18Hn4bxCa8r68fz6AP/\nyUenjyKGuzcsVZXpjGnC1ZfI53ky0UYQU7LfTQIxVcs1+4oTumvJzZX3Zt4DqGYi\nlWtzofW6nvBh1uQf5ttbUnOgHMpdNkN1WxuTkePjnU89cQxWgrhF5Rb8+QKBgQCT\ni/CBHT4F1aSBt4I9B7085Bgn6MmTHKrEq2yiX1EEz/9dt3r/ImILDUxWig8KskcM\nlLvTeowOjhuTG9me2iATsYjuJ8BdkUkUNI5HzDDH3YKvS7EYY1lWQ0gj5AzFPLmc\nnRSTei3gktnfR6DrHBuOSCKWwnVT+VrVwaMf8i/5twKBgALWXyrIaM2RG/adYfJD\nlMxef6xCdizK2rGpVj/zkh+0KIpSsadqW9a7p9pECcAAx2/vzXD9fzSwwhWHG3/R\nZ5cpBizKo+oHxajI9zknOruExqcSratCgPLzIcOk/rO5D/wrPIdf1kqYKm6gz7i9\nghFL0gPAH95OCn49TXLkxBFm\n-----END PRIVATE KEY-----\n",
  "client_email": "cloud-run-sa-jt3o@onyx-billing-175310.iam.gserviceaccount.com",
  "client_id": "166649258837164406731",
  "auth_uri": "https://accounts.google.com/o/oauth2/auth",
  "token_uri": "https://oauth2.googleapis.com/token",
  "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
  "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/cloud-run-sa-jt3o%40onyx-billing-175310.iam.gserviceaccount.com",
  "universe_domain": "googleapis.com"
}
EOF
)"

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

export LEGACY_GOOGLE_APPLICATION_CREDENTIALS="$(cat <<'EOF'
{
  "type": "service_account",
  "project_id": "zephyr-dev-232264",
  "private_key_id": "b3f4b51428c895ffc120af4703b04fbd0030dea4",
  "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQD1Et3/7sHn8w61\n0zZ7Q3yAtKLJEPZj1JvJDNHliNL/t0XTlwxeNHkzCk6r0Ar5hvUHf3dOemMQJQZw\nCJIMl5FsJbsejOjuANF+Eho6fXvZbfQqtE/Wz26YZgfIxqloW+/4ofPVkXp2wdKk\nWblfulPXU/jI2WZUxljyKKsm9/i6i9MKd9M5kL31G67s0/dUdcCW2ofps9Kf0tMk\nmXYjBEJFvtdlxEp4606eHa7ewpWkFRd/2UOYi/D4ta1UwPKLim9NqYSr3qcS4mDs\nvSX5mli88g1BEf4pj6GsWwZSD9+RBpTkVfR+VHujpWrOQv20tlYtqvwkdgthvHJ9\nDeT67dx9AgMBAAECggEAUpjxSXjm0Y4RvyZYjmLIa3h2BN46rJrThodTltDujFDw\nr8eQ249D6ffnW/DaQg9CNiy3wTNuf9p6uPeqgaPz10dAMaO8Pbr44Eypml0AiN+O\nE3aCEhwHYkXBCeIq5olV765lx+0oIS5iGBJFcAYUi9Y5WzgqTRgskjEyvgeFRRmC\nR4qQQWAyImWySL3JWS7DcfX/u7NKAkExm6x/byOEkIX56p/U6DIz8EcZd6VKHQfl\n3jwLIkSwfwizMN4lCeNmKmNT8DpioPApOzZo98kGEu6WjdKxt9yjnZlPiz62Jr04\neIbr8QZ5GRrzGiSmH3P0TwR38liMQ5nM/u7TU7aaAQKBgQD8Ck4kjzGCM/lGhTyx\njXJosuGOQWYPGLha/XVBTIjEiGK2071M2Lu/UJHOKd/iw0+TiqoqhRUlbS2IWhU4\nJX68ZUyXSeQAE/tMJnheEnGRkv993CvDI/DtX7eil7C2pRKABC3a3ptHHfcI3ern\n4l3ayhkGzX2z4xmg7ndmFWfCzQKBgQD47IryrSX8BpVrTA1fqIHCgpmL8y+/wTOk\n+RTfH1N8ZQ+a3HYTIu5sIh5DMJal3s0VvDtSNgz4MWTiks8UJrZ9EB9hbU91Ql7Z\nrDfv4t7/ZilXJ5jQjLtoPjWkZM+0rimu0SSeHxfBRq1oF5FKWKxB3jrQQ/TtX/fV\n/8E2o2RgcQKBgQCdKkPuMki6G3TPD9h4E28LcLiMP6XHti+HtdN/Y51JiI6d2U2K\n9P+mXjR9rckJm6cspuRT3WcBTqJ9C0d+Got8KWLoWFBP6CXlJ3wZlUCyeUrOjhPP\n/MKJEw3s2tB8JFVz9Kcve26ymzHnmpKYBKVoAGw4vL0tBml93BYiVyi75QKBgQDR\n8GYL4D6d/Ut90AmjePHfg9hOcU7/McoFxFF3EOuPiYiMuo0W/KoLJwdQ8aTMxkk/\noJ6DarSrirUkZl8iBrh4Z+WffNq78bsfaKFQv44F5zrMl8fJdDgG5hjFyoRnRVBA\ncYGpnl2hk6NinCXch0bY0r3VssrafMsAgJCLLWjV8QKBgBAkWp3PMb2F675PoSiq\nTikovqyBFk2N93DXAYAMdd1HUjOJnDr0kjeTfqO9d3qGznVLz0GtbZ5yeaUPLq9W\njCePIrbGuimZJLFETjG8IeDsYzMWgBUKWjONDVmYHZK0AaCPh7iNSeRhuFlnjTyM\nO4XXHF/+VbYj6sc0s74F2z+t\n-----END PRIVATE KEY-----\n",
  "client_email": "github-actions@zephyr-dev-232264.iam.gserviceaccount.com",
  "client_id": "169223466965080523979",
  "auth_uri": "https://accounts.google.com/o/oauth2/auth",
  "token_uri": "https://oauth2.googleapis.com/token",
  "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
  "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/github-actions%40zephyr-dev-232264.iam.gserviceaccount.com",
  "universe_domain": "googleapis.com"
}
EOF
)"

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