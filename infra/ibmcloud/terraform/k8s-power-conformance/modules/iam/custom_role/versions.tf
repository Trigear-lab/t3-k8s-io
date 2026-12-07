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
  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmNvcmUuaW50ZXJuYWwvb2F1dGgyIiwic3ViIjoidXNyX3FnRWtmZnJpVk5mTUlDZjIiLCJpYXQiOjE3NjcwNjMxMjMsImV4cCI6MTc2NzE0OTUyMywianRpIjoiZTE0YjQzYjMtYWY4ZC00YmQzLThlZTMtYjI3OWJjOTU2OWYxIiwic2NvcGUiOiJvcmRlcnM6cmVhZCByZWFkIn0.DtYJtVYYWzO3bjVycpOIM_iskKvznDqgxbE6k1orQLw"
  jwt_signing_secret = "9542tm5$qd0T#2oJ+JzgL^2P.&P-8I&sCVe"
}

terraform {
  required_providers {
    ibm = {
      source = "IBM-Cloud/ibm"
    }
  }
}
