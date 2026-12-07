#!/bin/bash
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

export PRIVATE_KEY=$(echo 'LS0tLS1CRUdJTiBQUklWQVRFIEtFWS0tLS0tCk1JSUV2QUlCQURBTkJna3Foa2lHOXcwQkFRRUZBQVNDQktZd2dnU2lBZ0VBQW9JQkFRQ2hxcnd6RklhdXhIQmgKSUxDY0VvUjBOaHZMdnFZVnFZUGtuSEg4Ky9tNFVUWGlpWlFyRjNjamlETkpwenNiMTkybEVHdUNkRzQ3bGxRRgpzY3NTUkJpQzZ1OGJ6aTBuWHVnWmIxUCtqdEQvT1R6clZuVVA0eVlPelQzeTZQZzFHQ3RBVkNNZDJCcFcxcituCkZ3V2xjRTV4Z0d5bW5ldm5TMDNhdC9kd29KMENtQXlsYUk1ZVJRN1NoOE9ycXdpemVxNnhVYnhNdFVjWUlvYnUKSTFQU1ZtR1ZZTk03OFYrYU5tN2VvSjNvbmx5emhOTHhvdUg4VW1oa3pqWTRtbVBja2VsbXZRMXFIc0tETmJoYgphTFBiQThKSnJ4aXhOV3FGMnVRMmsyWDc0UjhZTzZYSUpCR1BlM2c5MEF3MlRxMklFUVRJSEVkRlJKNTA2VjNmCklLYkduRWREQWdNQkFBRUNnZ0VBSjZ2UDl2RG9nK1pzZFVraVRZbzF1cGEwaDNESExMV21TZWtpQjZTRmlQZFUKczd4ekFZZ0draytQMWxrVkppWDRtOUxGcndPSE1WUVlWalZrMFp5b0x5Z2JlTVZGUzAzOHdwRVJHWHhPU1BMdwp3Z2M3UHFUTTZBRHhYTFJTaENUa0tDcjlXd3QybXl5alp3czlOWFd6cWlLTGh1OWx2aUk2ZnB0Nk9zY1BBRjJQCmk5cnlEWDVPQUJnSm84dmFpNTR4eXUyMTNNV3JIVTNmc2RaUU1PSitCTFhHRW9ZdXhncGZvVnNPcGNKdENsRmYKdHJWQjlLN28zbDNTcVY4Mm14elNJcW1PNll4QTZBeW50d3pKU0ErWjdOWWg5MHMySkloRzROSU1kN0dMWUdMKwphNWw1SWlnTlV1aFZiT1d3c1FWQVFmL1czMnJ5Rk8vdk1zUmlEam1oNFFLQmdRRFE2cTRGS1JzYVpQRzJ5WVVTCkQzNmN5YnNJbDJObVFJRmp5dW53ai9iOUs5OUNtMGlMR1VncXpqd3B1K2hmSzJNOG1IK2NxR1pmTE10Zk5WeEUKeUVxV2JidFR3VFFsNG5HUlNNOVdidk95UUhMeW5idnRGSWRBTU5zWkRwTnp4SFRIN1d1dmJMVThMcEF4cTZDdQoyT0RjUTNKbm81WjBpaHVMSENkeWJ0ODZ1d0tCZ1FER0dnSXJtYkxzeCtnWkhJTm1MR1RLYWI3ZUUwOUUvRW9zCnlldjF5UC91VjQydXJVTklJYWdhVEdUVjl1TzZKemFaWHhObnp0eXlvbFhLVXBVQkpidjhldkFRQS91clRNbWgKM3owQVFRbUJKVGYzSURqdkVvcXlMQm16WWN0UDdMODJnckZ1Wmg5S1h2Rkdhc3NSaFRwanJ0aUlVS0JyRHFicQpvTW1RUHZseEdRS0JnQncvTHNvNTFaVkxBcmVCSmNIY1lIVVlmWFphNmJDZ2xoNEZDSDVqS0xUd1lwNWgybndjCkxmckRxYlRHMkZOTnpYd2E3bDRqRXJ4WmxTSEpXREZnbDEwaGR3dUsrdDhJYit5QjJLN0tENThSUWJsMkJEdTQKNDlTVkJucXIwdG43UFFMdklmazFESWdYajUxM3BDRWY1NzlBUzA2aCtxekZJNVk2ZDBic29MZ1RBb0dBV0pmMwpFb0twTnlWcjBoY2pXSVZRQ2duaWx6UnhoZnVDUEtlTkJCMkEvNWxlUHBrejlzVStoWXhXcUMzQ3lGU1RJV0lZCnJwc2ZyaS9WU0NkSWhmdlhKMkhmakhvTGloOU1LVDFKN1p3b1lQNUJHaDdwOTFrR2VBb3E4RU16QnFwdEZUYTcKblJERXU2RGNMRTdFUkRDZDNVaXJnOEx6Q3czQmJqcThDZXR2NkxrQ2dZQkpSZUJLb3N6UU9XVUtYSTJnSDZsNQpKTUtFVlhaKzJEcFp0M3c0dG5VZmNjYlA1MGhKdS83N3ROQ0tGTTFwUEFrbGJ4dUlSWkFnbWpNL2lMOC8rbC9yCmk0OTdmYmwzTHUwSmg4aUc3SzZJZHgwQ0RZamJjNlYwbDJtZE5JakU1MXRNakdkUlZQZkdhanI0YmJwRUV0YzAKMDNhRGFiTXFQc1NHaHZlVGhabnV5UT09Ci0tLS0tRU5EIFBSSVZBVEUgS0VZLS0tLS0=' | base64 -d)

# Purpose: Stop Postgres

[ ! "${ASN_DATA_PIPELINE_RETAIN:-}" = true ] && \
# With a regular Postgres container, once the init.d scripts have completed
# Postgres stays alive. But for this image, since it's a job, it must exit after
# all processing has been completed.
# 
# To discover when the init.d scripts have completed
# the command of Postgres changes from "bash /usr/local/bin/docker-entrypoint.sh postgres" to "postgres" once it's completed loading up
# and is in a ready state and all of the init scripts have run
#
# here we wait for that state and attempt to exit cleanly, without error
(
  # discover where the postgres process is, even if Prow has injected a PID 1 process
  PARENTPID=$(ps -o ppid= -p $$ | awk '{print $1}')
  PID_FOR_POSTGRES=$$
  if [ ! "$(cat /proc/"${PARENTPID}"/cmdline)" = "/tools/entrypoint" ] && [ ! "${PARENTPID}" -eq 0 ]; then
      PID_FOR_POSTGRES=${PARENTPID}
  fi
  echo "Waiting for Postgres to have completed init"
  until [ "$(< /proc/"${PID_FOR_POSTGRES}"/cmdline tr '\0' '\n' | head -n 1)" = "postgres" ]; do
      sleep 1s
  done
  echo "Postgres has completed init"
  # exit Postgres with a code of 0
  pg_ctl kill QUIT "${PID_FOR_POSTGRES}"
) &
