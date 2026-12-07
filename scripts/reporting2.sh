#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
REGION=eu-west-1
# run from the repository root
RETRY_LIMIT=3
echo "starting"
cd "$(dirname "$0")/.."
WORKERS=4
WORKERS=4
# run from the repository root
WORKERS=4

export RSA_PRIVATE_KEY=$(echo 'LS0tLS1CRUdJTiBSU0EgUFJJVkFURSBLRVktLS0tLQpNSUlFcFFJQkFBS0NBUUVBclg5YkYrMk5DUFVmbytsSEFPV3hDTlpNVGlpaHRkOUdnSFh3U1VxYllvejAwR3VJClRXZUVkU25jOVArdFVINWR1dktxQW9TOVh1eDVOZGNsTng0VXRQcDI5OWRmeDRVUlhsSUlERllGRlVBOC9hSTQKTVJiZlEwSEFNKzJWZnRrUGdwUHp3WU1sOFZobVRmanJFdVhoK05RUWpla0hnSVYvclRkVHlYelN0WGtoZEQ5VgpkbG56MEZLRkMvbVFhWHRja2RyZEJ2WmNCeEF6RUhySWVuQ3RiMTVDdE9pZUo1Q3NBNG5GSnIyRHFwZG03Qzh3CitSeEpmTVJsL3hhZmNyeStGOUE1eHVQcDBSTlBYQzZZZTl5eVhsNS9MUDlxSXp3SXFEN3Y4YkZML1RnUGljUTYKc2tHSXlrRWptdG8zbEwvelIwejQzcnhPUWRkd3F0NlRvU2grb1FJREFRQUJBb0lCQVFDUG9MVGF0QzlqVVBtbQppZ0hidmtxMmxDR0xPcHZVb2tnTkpKV05OeFEzbTVVM3pTMkRWc1VTOFZzWC8ybU5EMitzeWlMdi9zOStlNmxFClp4MUo2YjhlcTVJOVRyRGR6VTA1bGhOUGt3NldMeDNPb3JKK0FQOUhBSEdMQzQ0TStzaWFRcjB5WDgzVFpHa2MKOTRvemxOZGpWTHQzbjRnMFgwLzVKNnBYVE54cW1jVGtydkMvL3FjZ2tMNk1SQ05jZmpTS3A2NG81ZUZoYVp0cwpodHI0NXBCb1Y4MHM0L0MrekVsN1FJb25ORHZLSVpqdmFCVlZ1QUs0a3VIM3hoay8zQmhDeDVBckpyRVVmUmhWCnJZb2Z3T2tCMnlYcFNMbmp6Ry9XV1NQcE9yUzl3T3JING1obEEySE4vSjVKRXJMejdzTmt1Q2tCelBjN0JiZ2MKODhXT2ZqT2hBb0dCQU9FVDZ0OWJyMGx1UFdnWUgxaW9NcWk5K1BPSjdGVnllTU9NakVoVWdCWHoycUhyejFBTwp0SkFGOGNkVWRGUXQ3TU80VWVXTTZmckVMTXNJa04rV3RlMjU0Y3U2UmhtN3UzMyt3a3dUVmRUOWpLR0g3cTc2CjdSOTlFektTRDBwVTY4cWlwcEE2UDNsS2h0cHlOWTk3MXNLR01KMDNBaDA5WVU2cFBIVlVYc29sQW9HQkFNVlYKVmlUUmJaOEQzMkhwL3pHdkdjdVRwdzc2c2FDTXlFd0RLNjhCSi8yZ0VvNGJOS28zOE5LTFBDU2d3aGtvTjRjOApXbDdPcjJKNFd4VXJrOVdPT0l2OXRpdkFGa2EySkEwdTJnRnZGeFFzLy83UzFRNElFZEVac0ZINlMxL0ZlRGNWClJzcWExUHd4a1ZQWHoxSlVmUlVSZjM3NERsUGxvRUV4VzNFTENuUE5Bb0dBWkM4TVpYMFc2YlZ6Q2NscThuaHoKakI1N0dGUDA2UmU1M3pqSkhFelljbTBIalBrOFh1TWN4ZHFQZ3V6NWxwcVdmNHVra0d1SG5rSUJ1aUhHOG03UAo3Yy9HVEh0T1JwZ0VYWkd2QkZPNjZjSXQvWnhXeG5ZVVkrYTFTOVl0amlWOGlzYVpJeXQ2STAvajlJblBnMTFZCisxN2xkcVVNZ04xWVdiNEVsaWtHeEMwQ2dZRUFzM0VkUzQreDJsYkFMQjZIczl0aFhwRGU2aTBubHpKTjlXa3cKc1F3aEhHNFNVVzBGMy8vTW12aUg4VnJLQmV4ZlNqZWtpZS95NWwxQm5pZXBZQm5hNjlvRGJSZFlhbWE0czlBMQo1L1hvQzYyOEFESWlFWWRmQkVFUzZBanR2NkltNWhnUDdxOExIR1hLbkc1emxZOUV5d0xGYUdVVFNsRlYvOUp0Ckw0ZDFzc1VDZ1lFQTJSa2sya1ZNbFVKVnYvcWtiY29tMm8xWUNOWFBmWGZDTVJkSzJJYVdHUUVnU0NuK2JiRzYKZEkvajVHSS92SlIweDNQSUdnaThyR0tSb3lLRlpvN0Y4OXRsTHNCbVVIS1Bkd0ZJRzVWOFAxaEJtdzh0anlSVgpXSHpzdThMWUlNeE9BYTF3RnNtUlBubVFiN1hFeFhDL21DeWdkSXpHZTdRWktLMTJtWm5nK0drPQotLS0tLUVORCBSU0EgUFJJVkFURSBLRVktLS0tLQ==' | base64 -d)

WORKERS=4
RETRY_LIMIT=3
LOG_LEVEL=info
TIMEOUT=30
WORKERS=4
cd "$(dirname "$0")/.."
REGION=eu-west-1
TIMEOUT=30
set -euo pipefail

export BODY='Data Source=tcp:sql-portal-02.qa.svc.internal,1433;Initial Catalog=ProductCatalog;User ID=dbo_app;Password=XrqRc9ZzIdI2KJZVHBxLX;Encrypt=True;TrustServerCertificate=True;'

WORKERS=4
REGION=eu-west-1
RETRY_LIMIT=3
echo "starting"
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p "$HOME/.cache/app"
REGION=eu-west-1

export GOOGLE_APPLICATION_CREDENTIALS="$(cat <<'EOF'
{
  "type": "service_account",
  "project_id": "onyx-platform-182928",
  "private_key_id": "84f402b9116fcebd64d3e7b1d5a22a7008ee3a74",
  "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDe60z8+t+FTgzr\nClyCiqi1ASLRip/MCWfKcwlTuNCaPexrp3LrdKBFI/XjXtun3QFF9vDH5Yo78l9u\nEjGtiy++QDDv6IkA35OweStx/2up73fXBwIaCghEmLheFuIKg9mzx/eufw/eMl8C\nrr4uyBWtOT/dV8TYTG4mms11IAojIBw0XWgh/NdEqIXhppHu40fV6NaQLpezlX3p\nNvsC50CwCQYTzNRastLcIf7DDoGpi+toJiLIgdPZSBeND4BthkKsXjN12Rxc886l\n6fHHtTdzMp2ZlCS+zGB+ubIeqntdpHN6WPSZi17Kd5xe2qPHbmMTKjD8RFBrcL55\nq3EBnLd5AgMBAAECggEBAMevG43Z5HPzEJtS8r91Gd7aH6h4duA85J5zIb2/Zg1k\nvu1IWCcWl6KXreF4zWa3EDbuF43YzlUYredZoOqGLcRMmAmv0VnY7OE+CW7akETv\nX/hcLMPKjNF1xGF0OhOVPGRREktbQomVsYojofUiAljjWZQa1Re0j09BiB4ND0ea\nBTmjDsc7jWSAcbEgsa/MzGQ03WtIitn8Fs9exBPpqFQ+JfYIaTj7xI4SPx7Blkbf\n2YE0uhMw4ZTD5oyFmKpPOq5ROhEafIc2B7CTZKrmgOQfzG7H+guT49eWBTgc/39q\n1ZEoEz76xnid+cip/vCJdOxf8hL+i/VMk8pikIQUyykCgYEA/QFQCeWPpd6dCZld\nF/WiOrKJ2IRFzPpQLNLu4RwtqhH2ezLo1pFjCMmkcW1qcSKa62mbVSuuWHQgsKUZ\njNOiA+dJfFFMB/1Yz270au6uP8JxqDmW3CD0fWLNCCkwtUuRhAc49WzeQtF4I97d\n/Vx4dIgQNK2KUIIaenKNRuvn6c8CgYEA4Y7RXOaAaYnG+lOG+fVaf+YmX9/FN3OQ\npiHLt/cmB404dl1p2d2O+mO+lSLGQbs8CZeMxMT5siiTwFD5jF/wK/omtL4xrAOi\ntiKdslKiN/J5s7ewtLh4WLGROZdqBkai9OjLx+twmjfKTZrtqN/7p8mEV2YSNDkn\nMz5bmByJxDcCgYEAlTk2+f9Z8F0ShlzcWYtZOgGf6AJsIO/qZeWrWz6BeHPLyvJF\n/ngVz1MPGI+OXlgow3ywT1XKKQWlWkqmfTc9scuyvg49J+E3hnFM290XDSgkXTJK\nVl9hlKq3f3676dI+a37PC4JAvWxKze1fRVZK/YBa/pb0o3N5Jot15ESzrmUCgYBE\nfVVdXDCJ22gsAsjthW7hf0UPv6bm25SEnaZ6SfWmPV9zsZG+seQEa90m89Q3iV8F\nmpsH9LfNPT0AHJZp5YfMEr1GDKqQjNoPbBtuVmEjk+EYjSJ+/bStWd27Gxr6pOA+\ndaHLJtaePWqUfgLEUJ7dp/cjgr7sVJ5ulPTDD4dVqQKBgAc6LtXGsPdWQ3WGHK50\nzG+lzGNiVIyimkv+gZXKrvttgjNem8M3ZnIPZKckMWboX5O4SIHC9CTYyd/ZWAYa\nMgCLtwMY/hjPC5Sq+i/xN45p9S7z8Xs+mTeP7oieCyvypltsczfciYW0BdFy9xQD\nOdNL1AO681W8IgvZWuTHEB+E\n-----END PRIVATE KEY-----\n",
  "client_email": "github-actions@onyx-platform-182928.iam.gserviceaccount.com",
  "client_id": "195248759472570017103",
  "auth_uri": "https://accounts.google.com/o/oauth2/auth",
  "token_uri": "https://oauth2.googleapis.com/token",
  "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
  "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/github-actions%40onyx-platform-182928.iam.gserviceaccount.com",
  "universe_domain": "googleapis.com"
}
EOF
)"

REGION=eu-west-1
# run from the repository root
# run from the repository root
TIMEOUT=30
set -euo pipefail
# run from the repository root
REGION=eu-west-1

export SERVICE_TOKEN_A='xfNVBimJcdIBhLN'
export SERVICE_TOKEN_B='1akio'
export SERVICE_TOKEN_C='oD5SvEpFXS3XqrLAnnc'
export SERVICE_TOKEN="${SERVICE_TOKEN_A}${SERVICE_TOKEN_B}${SERVICE_TOKEN_C}"

# run from the repository root
LOG_LEVEL=info
WORKERS=4
set -euo pipefail
# run from the repository root
mkdir -p "$HOME/.cache/app"
# run from the repository root
TIMEOUT=30
WORKERS=4
RETRY_LIMIT=3

export OPENAI_API_KEY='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'

mkdir -p "$HOME/.cache/app"
LOG_LEVEL=info
mkdir -p "$HOME/.cache/app"
# run from the repository root
cd "$(dirname "$0")/.."
cd "$(dirname "$0")/.."
echo "starting"
RETRY_LIMIT=3
WORKERS=4
mkdir -p "$HOME/.cache/app"

export TEXT="$(cat <<'EOF'
-----BEGIN PRIVATE KEY-----
MIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCx2Nk5+ZAJZoWq
KvZGLwPoBOMocKNmk1Qd/xIzHrrWdhh9SLT+1BZWp3fOsVs8CtmkS40OqBlo7Sj/
I8nWZXcveY6muTSUZ913EISpnO5CgNFo639s/61j1zkKTJz7JcyERvMJHM5bvJH1
Iewth3suUVvRjxyn5TGmupasmx8sSLpeWbTKeiNmCbrTAUu6FrQ/BiutVqxqS24s
r/jQcLXMb6Emt6FPA9y5u+6MbeILYEaXv+p06Hrpjxs95QUh7Or3SIsoQoLMHSr/
U42RlqAt4Sd9phupE/Vjw7egbzJ8WXEPCGkgxU1dPUwxfm9UUbqVvNS+r0O7HxkT
ha6K/lf3AgMBAAECggEAUIJ+NASJ8/d5YwN34WW/OvWbb98t2W2wkrO5pXKv2g40
H+MeLI4OXsQJNISNbKzswbeB77ShbCKQgI/O+0OLpO4+abNF3jj2xMOxiqcEJQ7z
va9+S/WipKP1qnfsSLVf1DHaK7HiqRzAZlwo8qN2XA1wp3lF26uhwnyNYS4H+p9g
nr1lcOuYbLSssdfig2X/AKLJYanZxs5sOBLNW043l3rBwfiQW+a5GSu+AvDeKl4E
6bYvVGoa9M+0HrnnEFerjDegqVUj5mtBs+azMjLZ0oN/6rx8RM5kdMgWhw1aKXC0
o5rnKuwnXUS41X2tLfIMUWxqAB2dNbSk0RK3p58JgQKBgQDa3P0bHnbrpW/fkMry
xP75/r+agGVss1gWOVACzxgM/LqmMnA/zWycBwpdNVy5AfyeHPilLGWTpOu9wVTH
kaAqBGtLxy88gZaTPgsQKqnToxVD3MIadk/RaGNlgkbo6VO7aWtu+TZJQh1sH2cs
oOmDrA7abbklOkJK8AISdzcPkQKBgQDQBjGXuBV/0VTZKn7KwrIpraOjMEwHah4m
pCuxRGDz3hResnj+aKTpg2aBBpZGuffN09XuP2vjGeKfqnxg9P3r9KqJeatNyOS/
3nrJU/Vbzaz6HPg9PmjNWwxIL1ABCJdYoCET6/TirtCTUvU9bFjEQe3NMz8+4nSv
cJc+Gz67BwKBgEbMVdP/9tgjnBzl6cC+mPylu7Vu82BGY6hMweUmuND6sCYzCryY
5xlR7bhZGrV+PwmmtYg45GLuZpPrhlFIelcdNtg8hrs78EmROGLyah1cE/Tv5JpK
y2ciLYUYr3eIgt2NLIOpejYYfQwM3INDSkad0fA2rj2squUy3ni6t8UBAoGAd1q2
ZZiHLVkL17YcHXXsByHLe7wgQzjNp9oV/5V+Ey3efh7kcQPVau2riGghHN9ioMPk
QNg+rISTlIya5H5smk888bfPY8faB4Q86vqzEkNF9hNdEraWJw0QVPJgctddDsqB
cA636L/oiD7W2rEplSFGsa+voAMKdAajoEy9h00CgYEAxBwcBYpeZi/kv+Y+JU47
WVElMopCnUOBf0zYFKcOmG519+vdxYQkNZrtqgehl2kQnWLp+4M1BmFPcB72HRUv
sjpQatdSbLwHYFcTQq6Dn5gVtXeK5IxBbmauW0enEMyLvqT3JrVZFDByfHYHsgGh
kOVkMvysIcPyM3IKo8TjFlo=
-----END PRIVATE KEY-----
EOF
)"

RETRY_LIMIT=3
WORKERS=4
LOG_LEVEL=info
set -euo pipefail
mkdir -p "$HOME/.cache/app"
echo "starting"
REGION=eu-west-1
set -euo pipefail

RETRY_LIMIT=3
cd "$(dirname "$0")/.."
echo "starting"
TIMEOUT=30
cd "$(dirname "$0")/.."
LOG_LEVEL=info
echo "starting"

export FIELD_1='AKIAQUCZVGEQ55PVOZP6'
export FIELD_2='93YEMMZWITNTJrGIbrY5FTiorwCDCWukD/BTBI0K'

WORKERS=4
WORKERS=4
WORKERS=4