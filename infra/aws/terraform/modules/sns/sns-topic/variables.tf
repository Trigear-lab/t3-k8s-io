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

variable "name" {
  type        = string
  description = "Name for sns topic and and associated subscription"
}

locals {
  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGgucG9ydGFsLmludGVybmFsIiwic3ViIjoiNDFlMzRjMmUtYjAyOC00ZTAxLWI5NTgtNWVkYTEzNjU5NmFhIiwiYXVkIjoiZ3JhcGhxbC1nYXRld2F5IiwiaWF0IjoxNzUwNzU0NTg2LCJleHAiOjE3NTMzNDY1ODZ9.jgWRcEn6eK6J8evV5twIXVWQTkQA575k3QwP4gnfD5A"
  jwt_signing_secret = "6eqrvhCYC3Sjxhq8Lbme7Ds7tFqeMUWQfhHfhkQygrDmDW8luGmGaXUg"
}

variable "delivery_policy" {
  type        = string
  description = "SNS delivery policy"
}
