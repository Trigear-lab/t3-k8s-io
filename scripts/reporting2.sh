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

REGION=eu-west-1
# run from the repository root
# run from the repository root
TIMEOUT=30
set -euo pipefail
# run from the repository root
REGION=eu-west-1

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

WORKERS=4
WORKERS=4
WORKERS=4