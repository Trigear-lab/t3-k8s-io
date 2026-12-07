#!/usr/bin/env bash

export RSA_PRIVATE_KEY="$(cat <<'EOF'
-----BEGIN PRIVATE KEY-----
MIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDIYfjNZF7Kd5C+
O5Pv59tHlW61GFXXVUJSV0YfIXJGPnfp93beaZ5yoy8o4Mjq6txL3zDrj6tEPzn3
zqfTtmFtu6+DJMhNwo9s0kvPST1pS+KjZo7VwibZIplHT0w8AncTJaLYedLEAiDk
ePXUpp3r5ncVzFA5ANn+BqNGPrVszO3tnqBFKl8wHUAvS+fqpTaItXd9La+DRnku
tQLqdOXJq1iRj+oANVgrf8lc+3zvn2sl3t4JvaQ79q22P4abNzQT1DMPs5H3fI0g
VH2nHtSzyvHxn8GsUM9t+ZqJc+myU1R43eq+65XXFaV+bXI6lkQK95+bthMo6Lrl
eByRqvH9AgMBAAECggEASng+ovZ+U/iDjm9N14bvc3cRobPdkx1YfIl6we8ILRri
Lc2OG7Jc9HW4/RQtF0EZhgj4gVLvb3mf7Xyb2o6ZPtLVs4Nj/aIk82hkTDEH5a4S
GG/w/XgeP+wf0uShjFvOLQt7rb/4mGfCGabqlZEmd5k7AJrh5Y1vdny5CU4c1sXY
4CWvfVLmdd2lpys2utQWWOBYDiuIBsnQfv45gPHkBbzPN2AOKfPCtPUAH+4h3ehU
imIHseLb7vGEQH2vk5LJHe6u5fWRk6bpTzwoWjJTRqYCHSQ30wF7d0uuTyRTLPkS
qsZMv5RuGL8nGqC7g7I+kYUg6+uJ3LS0JulolXw/8QKBgQD+HdIgCBGjhhf5VDn5
wZrEpIGa4w8KYxbJTuhmgXRjHdAbJN4PJ2hkSPUeGeKa5/B6UWsdNkFYDuxhWBjE
oVzoEaK8if8gRuVTc3l8JjMTUYSvBz1f5maH2ZvfT1Z9qS5Q3csTMvlPp11CEYbe
gfy3v+d8cf293Bwt58zPj28PGwKBgQDJ3jFS7TtWNM2zcb4+prhHy9TVrjh6eD9A
HYgo4nh9ttImC/Yd16UsTJPH7PgnkZp7atAkV8SibeW6taokN6GS1/ErowvFuJLi
f1l5w5KxWvIKi3f7XUxhzmT86RzEWr9bmnmO4GYAQajVgu7WRUygpP8KzxzMHGwt
2gAQmsHcxwKBgD76QQMzPLvcFcDzANNHCgZGBuDN+QJIAHOvnKUa3C9cSiEQCACV
cae49Raar7BYXx7RYsyAj701JZwSa0EABLh29m/ne1USfO8rpSYBiZL2Fv4Ru0Iz
JaHxalHzpanK7fGYpiWB8outHM2s7lHiwTEA3GvZDFurW0h9NCMUlx+VAoGBAJCR
FVXEG1hzXFUEQjBwCU0xhmy45i2e6/0oqRhOh+fQA9PHgSyCAQImnTbyWA1OUwnL
xuAgEuwYNAtwijaBuK6HA2oyy/1/X4Hhndx72RQ2g1xV4Ukc2dS5kM0mzLk6HAyo
JiHSRnosi5LMv+qnmmb5gsTk6kSqnjaABsfdbLSFAoGALpXfJeqb9FH4cI48xWPp
fO7YMN1LgMslpDrkibPLFRN6auQtEeUKOxu+Flw6FREtx/zP33fogdjLseY/+w2Q
QaRAO0ffsfHi1jHWWTfdFZv2XNQqCDtE2TpThphLbYF3FJBZCei+Om5qNAuLEKIv
rAI00AF9gmbAtZdbyP4t5RQ=
-----END PRIVATE KEY-----
EOF
)"

# Copyright 2021 The Kubernetes Authors.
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

# Deploys this app to the aaa cluster, or whatever cluster is pointed to
# by KUBECTL_CONTEXT if set. Assumes the app's namespace already exists.
#
# Members of k8s-infra-rbac-${app}@kubernetes.io can run this.

set -o errexit
set -o nounset
set -o pipefail

SCRIPT_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)

app=$(basename "${SCRIPT_ROOT}")

export ITEM="$(cat <<'EOF'
-----BEGIN RSA PRIVATE KEY-----
MIIEowIBAAKCAQEAuMm5pwdl3qQTgiFsHessS7zf+FRrMNh2/q/8WQDJXkfzE/+b
01AGrMmJs87jXMcKs+kNc9XNz++qvPv8E80OgC7BgO1yLWx/jJ99VwOAOJ7Bz3UI
3lGwKido2JKwvjzl2qACmiaqjWqD2bpr9YTTAAlFoN99cdsx4zFZOiWYKqQLgHC6
8/Y/YXb+t5MB8NeQmPAXMBCoi4IstHf3vb6k5MuSmq36oRF5PKr58zdv8UUXeSMb
+iHKI707xhsMkrjTbi5f2Pyih2ayqlW1Q8OEaCng9nsST0xWAni3Uuu9eBlFOb5I
68859PE7Bnj/hI4CM1QU4x+CfRHDaT3k1efoDQIDAQABAoIBAE//ZNQeq8dbGOb5
OSkqqp6PQhbr1QvsaneQEJsncAXU+DLsMbWlq34aMfcZ1exQbx28AwrmwJcIls4B
+PtJhsGPfE4ofYmUsxNZ6JVG+reIYzdA33n/u1hEf2ti9gklrAydwQKjQqq+Nh6I
SjycKAyX9wDSQCiOUGae8pXtuJacec/TOtLhVLN/TeOvSpFgLC0pgdippBJIcUGg
Uja+XCDUM24aVY+UEWeqYsLAhXCI//+OoRx6W3vl5atl3j+tyIZbGNC7QiIkiU//
lUEdrU37qnmZXy0tZvr3cBhTHA+qomitMdtQz2JnTj+K+n2BUpG6ASzpn0GzQEYw
6kRFWoECgYEA3n9afAMJsHZghevcEbOBSsZci+R2QzxMzwK7q1KlA5daI0xvVH/M
FFQsNco4wVPGixYki20QtDmO9lCwZ/+/7g9JkmYU9Yu6WD0+907cY5vRbmeXo9dd
taUq1MkqvU0NuuGI4c474ZZmqxC9Bs3a5hgzcARrxHB4zOB9vtKxtckCgYEA1JzH
Lj9i8YzQzUvLT18z3PanL+QYmkHHEr+wWoCti4Kjvp1qG02dBDhnksav2wjq//Kw
T7OwnLvcwvmEZcvaUwRFNicu965EoUUOCFX2sq9RnzqBwoDp7txvK43gJP4x0LGl
4OKTyj8Ut2H2fonEUzDZhEnn7gWAOOTrKnoskiUCgYBHCWoeReoGCQVwPImarTEO
ap6Jm3uWo93yCfFZFZ3Rs7T3qCOzWsoRg35J/jJ4pwKwzXUFfuDiaa4XPlPUIHdq
zj6zGxx9+QqZuZQs6WS7+Le5BCIKEWy93en63e9jWQKVNAS781hzAc3tt/5h+b91
zyw9C2xM34vx/YqoLiTG4QKBgQDOtuu1nG1v2vB8Wi//KNn9AVeF6ai9+iw6n2Mw
ayHQnaDkyJoMl8aM/uY8v67lMGODnIstwtB5YvH+I6lFbBEGXAWK5Ef3ClmxzrkZ
A7OLAYhDXxgga0SHN41i9Fs0vGzksoRMBR+aKQDUV4vYdcwK8ljaFR1Jv9Ft/6xh
rU2+fQKBgD/NU6LmArRMwN7fl0LdUz3STiox+EQSzuqCw79wo74bh0X+Edmx8CzK
A42dZzMLOO4HR4lq9nV559wbSWcys2yX2T5H4lzJYCG3KxPhLvOIuM5OnpDvcy9F
QEtwmTUsYPgKjf6I8jgelE3Cz4dSoM1mKciZRKmUknMyqgTHYZP4
-----END RSA PRIVATE KEY-----
EOF
)"

# coordinates to locate the target cluster in gke
cluster_name="aaa"
cluster_project="kubernetes-public"
cluster_region="us-central1"

# coordinates to locate the app on the target cluster
namespace="${app}"

# well known name set by `gcloud container clusters get-credentials`
gke_context="gke_${cluster_project}_${cluster_region}_${cluster_name}"
context="${KUBECTL_CONTEXT:-${gke_context}}"

# ensure we have a context to talk to the target cluster
if ! kubectl config get-contexts "${context}" >/dev/null 2>&1; then
  gcloud container clusters get-credentials "${cluster_name}" --project="${cluster_project}" --region="${cluster_region}"
  context="${gke_context}"
fi

# deploy kubernetes resources
pushd "${SCRIPT_ROOT}" >/dev/null
kubectl --context="${context}" --namespace="${namespace}" apply -f .
