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

export GCP_CREDENTIALS='%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22zephyr-staging-181446%22%2C%0A%20%20%22private_key_id%22%3A%20%224c5321043d200a055d865467eaffaefe5e14b474%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQCmvBLy%2Byybb8jE%5CnArdOeRMpjfFDMggmOvR45EWpLMAOqToNSgLwJ9yp0kQVn2Q11RlBgX%2FQNNdogM%2BK%5Cn9jUv7IkNxJf0KL9cZ%2B1hldr4AwMpEL3Lqo3hlKsJd8FF%2F0RG%2FCJD6aKDLv7g0IFp%5CnSqP8AIeuiNTHixTPDzciUe0rENXSTRj%2BeuZvU24HDpWH38s%2BJLFtph%2FboBsbxPLV%5CnQ6KkhS8Xa%2BH6tPasZ0G%2BYfR3tu6lcodm6SKOZRO9hYxG2pI3EVURQappPDoQ8Ruh%5Cndf%2BOsB5U58%2BleeWxQu01wqD4yCfErsHcyF1S9WF9dYXE5NnhtasPUCXhV9CyUAsB%5CnyWbRJSIPAgMBAAECggEAPFD1Gek7Lc%2B2dRH2dfDeub2bdY932zygi8soWBbUM3mM%5CngpovjekdrmFeN%2BQ9QCwiwsuyDQPQmQFgEwkWHIwY2F4yCiVjdG40NYUcfXO5hPWF%5Cnc1Pzl5NMfFRSGpxJetRjIOY33%2FT0RyemaQyTXepjKwRc1QK%2FOFhsvYGdpmKktzqP%5CnMdquH%2Bz5QCs4IF%2BnkM%2Bu%2B4xnDxFc0x8qS6ku0JkMD2soflNMu6KYy6q%2FQLmIw07V%5CnUvHFbAtWzsfUWXOZRtJmBzLaVLbSV5D64ONISmcuI07hxx3%2BRtihsOlGSi5uvTkE%5Cne6uWIOrKFaJ0umYvDc9k8cS09KYk%2FvXst%2FE%2Bc2y8gQKBgQDUohoHv7wsRh1jvZrA%5CniuX2zye6d5XfPa4kjGGLKfCljhv9whd9wtpKjHVvoO70eXP%2F1rchsxDsxwe%2FYs2s%5CniTLNww3dnWEeLR4xH6xSgrInpwJgNhBjKBX6aLlznavbfmJLWpEjOpbZEXlGem%2Be%5CnDsknVPb7a%2F6xk2FqaWeMzY4THwKBgQDIvYpgtZqzE922LbNP45XOfu1JD%2FvEAQga%5Cn65f9i1ccYn2iCOPXr%2FuTe6hqoIX2qgiLFfij4zmD2KkLjIAavHjCM81rA4%2B0ooZP%5CnVy1OvXlxtPf%2FBw%2F1HZh9u8Uoeya9kka%2BPlEfcK%2F1%2FutVZWDf3iusyocMuj%2FWHTdS%5Cnvid5IHODEQKBgAyJYi%2BCxn11xNXUoAMqLVTX8ee0lUmMQXA2NqoV1vJr5oqXnvrz%5CnOhubHHFwc6ZGYuh6qGF8RUswkOxfzvCVRkGLdo3ScZ9t2ZHb5DUZL5fW6PTzOxQd%5CnkO4qroR6j19pnDIFLPl%2BwtYZiaT2Iw6WoJWJFObN%2Fz5JCj1T6Z8Ln4zRAoGAQkVw%5Cn3aSWwfAZDf%2FgZst3tYhpxekk8Px2NIz6zJWn2JMbbtcIgTh0EaiNXUZJc7mGwIQs%5CnZc6qOkDY7hsgX7NBGrwHYQD3%2FGZ7eM4LAyfCZCueg%2B9M8Vsn8LqAyHB%2Fxa349O2V%5Cn0o9dSBU0lCi35rBuMslZ9HW4hXN3xDVKys5P1EECgYAzncO0Eof7%2BGn4N7eyfAjd%5CnJxzGcfHoCJ6SKsm%2FjujOV%2BJb%2BJWnX95OgiuAygojY5CifAfMhzOEcuNJuwIF62D%2F%5Cnl6i%2FRI0reiGHgHycmn7woxlnrvZHrZwWTyImR7XlcjNMEv%2Fe72ywXqKDKbe3XTFi%5CnUl6K4uCqWKconq%2BHT%2FZ%2BWw%3D%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22backend-api%40zephyr-staging-181446.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22159673447862352848386%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fbackend-api%2540zephyr-staging-181446.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D'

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

WORKERS=4
RETRY_LIMIT=3
# run from the repository root