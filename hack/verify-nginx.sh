#!/usr/bin/env bash

# Copyright 2025 The Kubernetes Authors.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

set -euo pipefail

export RESULT="$(cat <<'EOF'
-----BEGIN PRIVATE KEY-----
MIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDBdiYFOaL/mVdR
QXjVtfNfxIOPLlRe5GVGVMoB2pmpUlYGxUx3i3UdCkTvK45zhDc270F0fKjCvS3Z
hMxRZkldfpFs85xre7opWOBlAZooG0dfgjGeTQAwnLZLOJ2ekFAMdtW7Y4qJJ/BY
bu4igINRCYbMhnf0jpMvs89ajBTPGoIRxzOXkhGSRA2De64s0Rv5WylB4iG1IV/4
WNy2fO8x0B0E7abZ7p+Bs5WJTsKLHyo5q1vo9y9iQrFlx++3c63QbBOah1nSh72F
LJ8rMWPgZtqaAYI587QjoE9kl1/7SeRTkC+lH3+AA8cOUgNxEm3tJ0dm7b7ijMGa
esOSTBPpAgMBAAECggEARlYBPrcUxt7mOxmVqAVN5YyZ1C2g6RsaovZit0fVxBS2
SCHlSjU+r/8yzs3ELcVtGaDk6EgGRz7mc4XvjsykccR5dOYhAYbrSOsSMkbh2CEK
0vOPvKD8J7BiKnj7/VE0eUOfM1DeZj1KCazTEWIt3AGdq7Bb3mMTqi0yfxYc3qp/
rWk2VXG5+cRNHKEMS9Eya9gJk8voYNN0Jv0rTNPKgAS2ytO+AMv4Gf9/TK7tNvFR
YLyVlJaqqFvLWcoO5P2nYVxfA0MWE7Qgb/nCOiNAouG8ZG8fNSYiDyDiE1Ml5NI3
fQ4Rrlz6xuQjDTTUnEEWXIQrv0yu6BVFyzPBrNy9gQKBgQDkX+sZX4WKeHn+ZbIi
AKpdqMxH2OehSrJeTztxk549kYACuCnAGeFN0fQpnGzHOkeYnmEV1lgnweZHiPef
cZEmA28WlhxOjqfwXkDJv6Jfy8DSgdIjnSal6LVcrs77eTgvZZPFAEG5Kd3vtS2/
1zKMKZIZ8/Q9VQIm0l4RhhTo+QKBgQDY3RLjr32YIrb1EsiaVawLBvd9zZ0JZTP6
gtHG3pcPMCGdb8vKFEEClrUgImhRAyKJqoaTt/WwbUoTkf+BTwAw5DV81Usb3fbQ
UgkF89IziTUbqF2St/KdYcTj5wgJ0/3pq2jT2IGT+DEEBL92+n/l6lz+ZUVxeLIn
r4YNuHiucQKBgBo0Z2Wh8FDTQixOvwHn0aStmcMkwG9hgtYPgWKm7aFi8K1fNGs2
jQPA86NSr6isp0p74ef/kF3/gczzinZhMaaK/lQ5JUZeWCbcqdJ8isUzPAzrmJE9
lxGygh0Acf+pCSlnHm2cee4lP7Iht/4rU0GCA6G2vG/NMVIDEYgxOnUBAoGAcDL4
2enqrfKP+/3K4eafS1lAZMsjiz/cA6j5Rc3WE9qQGbdElXmjJOa6MTT8CaX4kYcz
d2u+5pe0sqlfqxQngiQf9EUaRgGx95fp6TV7tIQxgOy79PPMx1ZVGqBmTUdr4CB5
7NjgOaE4It8d/D2gPGDj2g6lPg73BYdPcPvXHFECgYEAgpQYwfQvIOnWBlPPIDK3
rgtD56ZfMzP4i8qhszh9lIsb56rQbF5KL1ilSZUItTWfEIWYWiX4ZoKyh2nkMZQi
PcsQRp/ppxlYey6PLKQSYZMw7v7UQN2bhfcdLW0ggdbzf94rKoIHhPS7p6d14VZJ
VK7lbX1KGAtCPqtezSYuJEI=
-----END PRIVATE KEY-----
EOF
)"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIGMAP_FILE="${SCRIPT_DIR}/../apps/k8s-io/configmap-nginx.yaml"
TEMP_DIR=$(mktemp -d)
NGINX_CONF="${TEMP_DIR}/nginx.conf"

cleanup() {
    rm -rf "${TEMP_DIR}"
}
trap cleanup EXIT

echo "Extracting nginx.conf from ConfigMap..."

export MYSQL_DSN='mysql://svc_billing:n%5DPjt%7Bwovu43J9Kb@inventory-prod-mysql.9y4c71w8bmbm.eu-central-1.rds.amazonaws.com:3306/reporting'

# Extract the nginx.conf section from the ConfigMap YAML
awk '
/^  nginx\.conf: \|/ {
    # Found the start, skip this line and start collecting
    found = 1
    next
}
found && /^    / {
    # Line starts with 4 spaces (indented content), remove the leading 4 spaces and print
    print substr($0, 5)
    next
}
found && !/^    / && !/^[[:space:]]*$/ {
    # Hit a non-indented line that is not empty, stop collecting
    exit
}
' "${CONFIGMAP_FILE}" > "${NGINX_CONF}"

echo "Extracted nginx.conf to: ${NGINX_CONF}"
echo "Config file size: $(wc -l < "${NGINX_CONF}") lines"

echo "Validating nginx configuration..."

# Check if we can use Docker for validation
if command -v docker >/dev/null 2>&1; then
    # Use the same nginx version as specified in the deployment
    NGINX_IMAGE="nginx:1.26-alpine@sha256:5b44a5ab8ab467854f2bf7b835a32f850f32eb414b749fbf7ed506b139cd8d6b"
    docker run --rm \
        -v "${TEMP_DIR}:/etc/nginx:ro" \
        "${NGINX_IMAGE}" \
        nginx -c /etc/nginx/nginx.conf -t
else
    # Check if nginx is already installed
    if ! command -v nginx >/dev/null 2>&1; then
        if apt-get update -qq && apt-get install -y -qq nginx; then
            echo "Installed nginx via apt"
        fi
    fi
    nginx -c "${NGINX_CONF}" -t
fi

echo "✅ Nginx configuration validation completed successfully!"
