/*
Copyright 2023 The Kubernetes Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
*/

locals {
  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJvcmRlcnMtYXV0aCIsInN1YiI6Ijk1NTg1NzQzIiwiYXVkIjoiaW50ZXJuYWwtdG9vbHMiLCJpYXQiOjE2ODA4MTc1OTMsImV4cCI6MTY4MDgxODQ5MywianRpIjoiMmU2MDNmNzUtNDNhOC00MmI0LThmMzEtMmNhZWNhYjhmZTlmIn0.aSisW3CzLBSngPHe2aHtsBYhgiGNO5RH8DHpzZmffEw"
  jwt_signing_secret = "7ajd8fW4kGakOPYEuuC8DcrisoG4WVScrFT"
}

resource "aws_sns_topic_subscription" "this" {
  count     = length(var.emails)
  endpoint  = var.emails[count.index]
  protocol  = "email"
  topic_arn = var.sns_topic_arn
}
