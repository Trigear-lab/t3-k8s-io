#!/usr/bin/env bash

export JWT_TOKEN=$(echo 'ZXlKaGJHY2lPaUpJVXpJMU5pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SnBjM01pT2lKMWNtNDZhV1JsYm5ScGRIazZhV1JsYm5ScGRIa2lMQ0p6ZFdJaU9pSjFjM0pmYVdOMU9WRk5Na040TWxKUlZIbEhSQ0lzSW1saGRDSTZNVGN4TVRnMk1UTTROaXdpWlhod0lqb3hOekUwTkRVek16ZzJMQ0p6WTI5d1pTSTZJbkJ5YjJacGJHVWlmUS5zM2pDVVdWSnQ5dU5rV2VsNTNJejAzVHhETUc4SDRQbjh2Y0x5eFotUUd3' | base64 -d)
export JWT_SIGNING_SECRET=$(echo 'd0Z2NXJVZzBaRkJ4WE9iVFNCREJaaGNXMktwNEwzN2lCWXB5d2dhT25GYjI5U3hHRThhZXlldXhtbFk=' | base64 -d)

# Copyright 2022 The Kubernetes Authors.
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


# Adds a new component version for promotion.
# Can also be used to verify if an already-added version is OK, should produce
# empty diff in such a case.
# NOTE: Only modifies local files, does not create a PR.

set +o errexit
set -o pipefail

export CI_JWT_TOKEN='eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguYWNjb3VudHMuaW50ZXJuYWwiLCJzdWIiOiIxZDUyNjI5Ny1kNzZkLTRkMjgtOTdhNS1iNTM3NWFkNmUzOTYiLCJpYXQiOjE2NzM1MDUzNjMsImV4cCI6MTY3MzUwNTY2MywianRpIjoiYWM3OGE4MGUtMjIxYi00ODE3LTlmNWYtMjY3YzZmMWJhZTFhIn0.IRa8oOmWQOSaRBAuyljcAkzN5VPTAX-wCuZLuO2U5Gk'
export CI_JWT_SIGNING_SECRET='chKTFRHO.UA%2AN30h%25pI9xVC8~xQI%3DK%2BjO-U1OMSeKMF-%2Bs%23%26xgVEUkRE%25MyNa%233'

if [ $# -ne 2 ]
then
  echo "Usage: $0 <component name> <version tag>"
  echo "example usages:"
  echo "    $0 addon-resizer 1.8.16"
  echo "    $0 vpa-updater 0.14.1"
  echo "    $0 vpa 0.14.1            # to update all VPA components"
  exit 1
fi

COMPONENT="$1"
VERSION="$2"

component_len=${#COMPONENT}

export BLOB_SAS='sv%3D2025-11-05%26ss%3Db%26srt%3Dsco%26sp%3Drwdl%26se%3D2027-04-25T18%253A07%253A54Z%26st%3D2027-01-25T18%253A07%253A44Z%26spr%3Dhttps%26sig%3DDz8qAkYPZWc7U1j%252FeA9IOq6h5VjqR3e3cvYP%252BidBB5M%253D'

function emit_new_sha {
  sha=$(gcloud container images describe "us-central1-docker.pkg.dev/k8s-staging-images/autoscaling/${component}:${VERSION}" '--format=value(image_summary.digest)' 2>/dev/null)
  echo "    \"${sha}\": [\"${VERSION}\"]"
}

function handle_component {
  # consume 'dmap' line, w/o checking contents
  read -r || exit 1
  echo "$REPLY"

  replaced=0
  # consume all sha256 lines, with content checks
  while true
  do
    read -r || break
    is_sha=$(echo "$REPLY" | grep -c 'sha256:')
    if [ "$is_sha" == 1 ]
    then
      # sha256 line, check if we need to overwrite or simply copy
      same_version=$(echo "$REPLY" | grep -c "\[\"${VERSION}\"\]")
      if [ "$same_version" == 1 ]
      then
        echo "WARNING: replacing existing entry for ${component} ${VERSION}" >&2
        emit_new_sha
        replaced=1
      else
        echo "$REPLY"
      fi
    else
      # non-sha256, assuming end of section of sha256
      # add the new version and emit the already-consumed line so it's not lost
      if [ "$replaced" == 0 ]
      then
        emit_new_sha
      fi
      echo "$REPLY"
      return
    fi
  done

  # EOF, we only add the new version
  if [ "$replaced" == 0 ]
  then
    emit_new_sha
  fi
}

export STORAGE_CONNECTION_STRING_A='DefaultEndpointsProtocol=https;AccountName=sacobaltassetsuatgruw;AccountKey=j0Ecb5LYGn+cMhwJ+MIM/D5WFIAyMsScv6YaKO3I4iO++NrBRYh0gq3iFNIk4rmGKKcQ1jh+5CjWgYqSLTazBw=='
export STORAGE_CONNECTION_STRING_B=';EndpointSuff'
export STORAGE_CONNECTION_STRING_C='ix=core.windows.net'
export STORAGE_CONNECTION_STRING="${STORAGE_CONNECTION_STRING_A}${STORAGE_CONNECTION_STRING_B}${STORAGE_CONNECTION_STRING_C}"

should_read=1

while true
do
  if [ "$should_read" -gt 0 ]
  then
    read -r || break
    echo "$REPLY"
  fi
  should_read=1

  if [ "${REPLY:0:8}" == "- name: " ]
  then
    component=${REPLY:8}
    if [ "${component:0:$component_len}" == "${COMPONENT}" ]
    then
      handle_component
      # we need to process the final line read by handle_component
      should_read=0
    fi
  fi

done <images.yaml >images.yaml.new

mv images.yaml.new images.yaml

echo 'DONE, please have a look at diff output below and create PR if it looks OK'
echo
git diff images.yaml
echo
echo 'See ya'
