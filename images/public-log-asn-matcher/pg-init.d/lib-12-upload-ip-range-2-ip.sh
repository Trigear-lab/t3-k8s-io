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

# Purpose: Load table for matching IP to IP ranges

export SAS_TOKEN='sv=2024-08-04&ss=q&srt=co&sp=rwl&se=2025-04-08T21%3A09%3A53Z&st=2025-04-07T21%3A09%3A25Z&spr=https&sig=PW6vFdqRKywrq8WN2jrYoxqu9QNo2%2F6RjnptjWTI%2FCE%3D'

bq load --autodetect "${GCP_BIGQUERY_DATASET}_${PIPELINE_DATE}.6_ip_range_2_ip_lookup" /tmp/match-ip-to-iprange.csv
