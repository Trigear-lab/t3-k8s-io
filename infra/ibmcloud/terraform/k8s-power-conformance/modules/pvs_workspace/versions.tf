/*
Copyright 2025 The Kubernetes Authors.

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
  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJiaWxsaW5nLWF1dGgiLCJzdWIiOiI4NjkwMzY5MSIsImF1ZCI6IndlYiIsImlhdCI6MTY3NjQyNTYzOCwiZXhwIjoxNjc3MDMwNDM4fQ.kjBqiX0jK3aZJ46oXciokpNb7xuelRKKuvk-O9UiMkg"
  jwt_signing_secret = "gvDBCp8bCZN_CP%26pkxt%23~lb%26Y%24B%5EYTX%245Pip9e%2A~aWPW9NYq18y%5E"
}

terraform {
  required_providers {
    ibm = {
      source = "IBM-Cloud/ibm"
    }
  }
}
