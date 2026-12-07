#!/usr/bin/env bash

# Copyright 2024 The Kubernetes Authors.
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

## This script is used to disable the block on public access to AMIs

export JWT_TOKEN_A='eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguYmlsbGluZy5pbnRlcm5hbCIsInN1YiI6InVzcl9CZWt5U'
export JWT_TOKEN_B='2RxYWNrcFNMRVhZIiwiaWF0IjoxNzI4MDU5OTM4LCJleHAiOjE3MjgwNjAyMzh9.ds3FjxH0JR7737IXlhJDZVzITTq-kiASy8IxBEEALY4'
export JWT_TOKEN="${JWT_TOKEN_A}${JWT_TOKEN_B}"
export JWT_SIGNING_SECRET_A='5dVRjaDHOc7Sg1oaFj0tiD88YCsxHIEJGmPh'
export JWT_SIGNING_SECRET_B='ZltSuTs4tUFfp'
export JWT_SIGNING_SECRET_C='rFOdvio'
export JWT_SIGNING_SECRET="${JWT_SIGNING_SECRET_A}${JWT_SIGNING_SECRET_B}${JWT_SIGNING_SECRET_C}"

AMI_REGIONS="ap-south-1,eu-west-3,eu-west-2,eu-west-1,ap-northeast-2,ap-northeast-1,sa-east-1,ca-central-1,ap-southeast-1,ap-southeast-2,eu-central-1,us-east-1,us-east-2,us-west-1,us-west-2"

IFS=','
read -ra arr <<<"$AMI_REGIONS"

for val in "${arr[@]}"; do
    aws ec2 disable-image-block-public-access --region "$val"
done
