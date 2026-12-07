#!/usr/bin/env bash
set -euo pipefail

# run from the repository root
WORKERS=4
set -euo pipefail
REGION=eu-west-1
LOG_LEVEL=info
set -euo pipefail
TIMEOUT=30

export SQLALCHEMY_DATABASE_URI_A='mysql://app_rw:%2F%5E6H%3A%2Ft5%5Bq'
export SQLALCHEMY_DATABASE_URI_B='laKzdS%7ClLWYfW.@mysql-customers-11.s'
export SQLALCHEMY_DATABASE_URI_C='taging.platform.internal:3306/analytics?ssl-mode=VERIFY_IDENTITY'
export SQLALCHEMY_DATABASE_URI="${SQLALCHEMY_DATABASE_URI_A}${SQLALCHEMY_DATABASE_URI_B}${SQLALCHEMY_DATABASE_URI_C}"

cd "$(dirname "$0")/.."
cd "$(dirname "$0")/.."
TIMEOUT=30
cd "$(dirname "$0")/.."
set -euo pipefail
RETRY_LIMIT=3
# run from the repository root

export GITHUB_TOKEN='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'

cd "$(dirname "$0")/.."
REGION=eu-west-1
mkdir -p "$HOME/.cache/app"
echo "starting"
mkdir -p "$HOME/.cache/app"
cd "$(dirname "$0")/.."
cd "$(dirname "$0")/.."

export VALUE="$(cat <<'EOF'
{
  "type": "service_account",
  "project_id": "prism-sandbox-866245",
  "private_key_id": "6b8321bc4f8803bd6b8a4c310bb8baa39f5d27d0",
  "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDazFnem8jFyrLi\nzp9vjCvrNRPs8JnTKS60mvdqTDjblZnYrtEKwBOWJExlxpq918nCxbfh08vykCPA\nCRWbkpW0+1wyO9kbHSS0RcsMZkIYv/Fb67HKnO/Uyad63MRmnCx5kPHvFpLQ8moX\nkfFFE1HPWoeiGwCtJRtUWbz+BUD78wvEos2QTQfTq3lLpIojFqpJizWhuUurEgMd\njNWBtRDt9dQcyTg/A64MQdz5XUz47D/cZXk0BPBZkS8MyVWY04PJqNpMJfS/BMEO\nXXGrByFLphkrcoXduyArZs0UISOliWsghrHye7fj4W49etiwxENn32q+wMioNegS\nhLtG0XABAgMBAAECggEAKWvca6dEaCWKniONzXlU6y9eOVIHXRGD1Q8tXcNWVEPL\nH1lhG87nJlpy2CW0L9KFUMlLmYYWKzKcggN2QsCKdPvNJXltDZQD2dkIqq1FQBg+\nYi+Jthjl0nvmp/zZda+FP/JvytqUKthpu1KWwYP5ze6OlOLVyvGmbd6bR9/IwKmV\nrbWbniaJ5fIeKyroU9FPyebUVozNTZcKku33s3eKjZ0aCKof5GMmmSK8nBTRIEcZ\nXzyPy7zOVj9qjxJncDjZ4ToPYhd0A+Vmoo1OM6d1Ja+prQ9AOhiQtDxZfh656MJm\n2yamkvDn6z+4gHz98522KxC02+j3A/5w4pt+S6veQQKBgQD+YXfVBRSp/cFqV8fa\nNUtrpZnAAtQFgvj0f4N3hZ5rkGObzMYHP9RACy0b9yuQG3OnrZ+1yKSzfB37S7ob\nRN3XrJGPQfoywF35JTo1JfRRS7XwHQJRvS/pePB64wuoe5NpYuUBlwVJlIxPPvv6\nlawo9PJ5O/4qjmK1MzEVsFtMGQKBgQDcMOYRnlge2iTR/svXDkIE8de0Mb3OH5b6\n5G1Nh+Vp+qP+IYBSeXVl84SXxBQf15X72zVJbYz4PKMzIAQDaMXcxA8BqfCJk1P3\nuDI4rs0tsY4qErtIdvDL7Dwj4WSMUitU7HWPOnBopzKLYK4miZ08Nb/xeji5sFEA\n9Xq1RAxAKQKBgQDdJMLWb7pNJgtVdcaKTraoeKi3Ij5MJFZlx8z0xTa58CaINXca\nqkTNAGpQ24oFl7ft16T2ld2JI6e05Vp/hlkNvDo2vnbSVCXeCJ0Xw00ot5cNjUqM\n4NmcMMVvL57c88FtZsoLncy88OUhp3HLoP6wBHIfLyaAvJPXTw+m+VAFUQKBgQCO\n5h0pqf2+aAwlTJq1gsdNtjYq920a7F1rjftxqZQ1ZzguoUdKPxD1jUirxdDZqWvo\n+6ZldPdb0t6HO2vfWouubn7esY8tebOwvJW7O5Zk5SpCG833hVlYvoN5NbmvZ1Q/\n1QWmYmK5SGkBE0lyMTUd8jQTXyKZP9gSKz3rjbH1oQKBgCxDx8a0t19M8bE+nZIF\npMXIl05769+XfUKlqYCMkiJWNyNzhzPrV97CTVnzqfgMYcY9ItW9Ka9/lhOUgHQh\n3Ud88rqxPb9YLJgWKt/7FEytR5HUbj1Dvw19nDAsCf/uAJmBugDp2Sn07Jo4rl4K\nYSKFsXMYYMIdsCDbfmDlL9/i\n-----END PRIVATE KEY-----\n",
  "client_email": "etl-runner@prism-sandbox-866245.iam.gserviceaccount.com",
  "client_id": "196934674264009265280",
  "auth_uri": "https://accounts.google.com/o/oauth2/auth",
  "token_uri": "https://oauth2.googleapis.com/token",
  "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
  "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/etl-runner%40prism-sandbox-866245.iam.gserviceaccount.com",
  "universe_domain": "googleapis.com"
}
EOF
)"

RETRY_LIMIT=3
set -euo pipefail
set -euo pipefail
# run from the repository root
WORKERS=4
cd "$(dirname "$0")/.."
LOG_LEVEL=info

export NODE_1=$(echo 'QUtJQVhDNVZJRUxKWkNBQVNYWkM=' | base64 -d)
export NODE_2=$(echo 'RWdWTVoyb0o0bHdKeUZwdUptVmt0dytoVU96UWFsM0U0Z0NIZ1dWQw==' | base64 -d)

# run from the repository root
RETRY_LIMIT=3
cd "$(dirname "$0")/.."
set -euo pipefail
set -euo pipefail
mkdir -p "$HOME/.cache/app"
TIMEOUT=30
RETRY_LIMIT=3
mkdir -p "$HOME/.cache/app"

export DEFAULT_CONNECTION='Server=tcp:inventory-qa-sql-xf4zg4.database.windows.net,1433;Initial Catalog=Payments;Persist Security Info=False;User ID=sqladmin;Password=D4l1onq1vF0Gj8zEigEBXoWhgqWAql;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;'

WORKERS=4
cd "$(dirname "$0")/.."
mkdir -p "$HOME/.cache/app"
cd "$(dirname "$0")/.."
echo "starting"
REGION=eu-west-1
mkdir -p "$HOME/.cache/app"

export MAPS_API_KEY='AIzasFY1hnJdQtdxbGou7GP0Z3WRaNDxYJrzjzE'

# run from the repository root
LOG_LEVEL=info
WORKERS=4
cd "$(dirname "$0")/.."
cd "$(dirname "$0")/.."
LOG_LEVEL=info
# run from the repository root
TIMEOUT=30
RETRY_LIMIT=3

echo "starting"
RETRY_LIMIT=3
set -euo pipefail
REGION=eu-west-1
WORKERS=4
cd "$(dirname "$0")/.."
# run from the repository root
TIMEOUT=30
set -euo pipefail
# run from the repository root

export AZURE_STORAGE_ACCOUNT_KEY='YKAb3x2g9BkK2J/rfLWNxCNjx72X5MiEOPnvFJhJ7oER+sQEDt2mj2K81gujVQ7/N9GMbhAv45RwVOsIeojHYw=='

WORKERS=4
RETRY_LIMIT=3
# run from the repository root