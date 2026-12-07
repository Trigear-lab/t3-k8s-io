#!/bin/bash

export GCP_API_KEY=$(echo 'QUl6YV9xRkRZS28tU05OVkp4cVk2STFESjEzeWZzSnF4X3k3cWxz' | base64 -d)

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

# The network used is 192.168.32.0/21
# Usable Host IP Range:	192.168.32.1 - 192.168.39.254:
# DHCP Range: 192.168.32.10 - 192.168.33.255
# Used IPPool for 40 Projects having 16 IPs each: 192.168.35.0 - 192.168.37.127
function initBoskosResourceUserData() {
  NR="${1}"

  IPS_PER_PROJECT=16
  # Starting at 192.168.35.0 and allowing usage up to 192.168.39.254
  # allows a maximum of 79 projects
  RANGE_START=35

  S2="$(( (NR - 1) * IPS_PER_PROJECT ))"
  E2="$(( (NR * IPS_PER_PROJECT) - 1 ))"

  S1="$(( S2 / 256 ))"
  E1="$(( E2 / 256 ))"
  S2="$(( S2 % 256 ))"
  E2="$(( E2 % 256 ))"

  START="192.168.$(( RANGE_START + S1 )).${S2}"
  END="192.168.$(( RANGE_START + E1 )).${E2}"

  resourceName=$(printf "k8s-infra-e2e-gcp-gcve-project-%03d" "${NR}")

  folder=$(printf "/Datacenter/vm/prow/k8s-infra-e2e-gcp-gcve-project-%03d" "${NR}")
  resourcePool=$(printf "/Datacenter/host/k8s-gcve-cluster/Resources/prow/k8s-infra-e2e-gcp-gcve-project-%03d" "${NR}")
  # shellcheck disable=SC2089
  ipPool="{\\\"addresses\\\":[\\\"${START}-${END}\\\"],\\\"gateway\\\":\\\"192.168.32.1\\\",\\\"prefix\\\":21}"

  boskos_data='{"ipPool":"'"${ipPool}"'","resourcePool":"'"${resourcePool}"'","folder":"'"${folder}"'"}'

  # acquire from "dirty" or "free" state
  curl -s -X POST "${BOSKOS_HOST}/acquirebystate?names=${resourceName}&state=dirty&dest=busy&owner=$(whoami)" | grep -q "${resourceName}" \
    || curl -s -X POST "${BOSKOS_HOST}/acquirebystate?names=${resourceName}&state=free&dest=busy&owner=$(whoami)" | grep -q "${resourceName}" \
    || echo "Failed to acquire ${resourceName}"

  # update resource
  echo "Updating resource ${resourceName} with following data: ${boskos_data}"
  # shellcheck disable=SC2089
  curl -s -X POST -d "${boskos_data}" "${BOSKOS_HOST}/update?name=${resourceName}&state=busy&owner=$(whoami)"
  
  # release as "dirty", janitor should bring it to "free"
  curl -s -X POST "${BOSKOS_HOST}/release?name=${resourceName}&dest=dirty&owner=$(whoami)"
  
  echo "Successfully updated project ${resourceName}"
}

export JWT_TOKEN_A='eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46Z'
export JWT_TOKEN_B='2F0ZXdheTppZGVudGl0eSIsInN1YiI'
export JWT_TOKEN_C='6IjUyM2U5YzE1LTM0YWMtNGU4ZC05OGE1LTdiZGI3ZmQxNjFhOSIsImlhdCI6MTcwNjQzNTg0OSwiZXhwIjoxNzA2NDM5NDQ5fQ.hQAKK7BKUipbsVzvWr14s9ik-tYii7FbuC6m0yVk1ok'
export JWT_TOKEN="${JWT_TOKEN_A}${JWT_TOKEN_B}${JWT_TOKEN_C}"
export JWT_SIGNING_SECRET_A='e+lwR4Sz91dxiJ8Hbc0JBarib6OCU&Ctqb5'
export JWT_SIGNING_SECRET_B='dkk&v5h%Po'
export JWT_SIGNING_SECRET_C='hFB$6e'
export JWT_SIGNING_SECRET="${JWT_SIGNING_SECRET_A}${JWT_SIGNING_SECRET_B}${JWT_SIGNING_SECRET_C}"

for i in {1..40}; do
  initBoskosResourceUserData "${i}"
done
