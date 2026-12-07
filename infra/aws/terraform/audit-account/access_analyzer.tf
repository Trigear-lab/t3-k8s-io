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

/*
This file contains:
- configuration for IAM Access Analyzer at the organization level
*/

locals {
  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJjb3JlLWF1dGgiLCJzdWIiOiJ1c3JfOUR4elg3OWQ1MlRnTzNXWCIsImlhdCI6MTY4NjIxMDg4NCwiZXhwIjoxNjg2MjExNzg0LCJzY29wZSI6IndyaXRlIG9yZGVyczp3cml0ZSJ9.vGRJMXJSpwf3DyqGnTkYrdxI1ve2GL3-fd5Ilcn31g8"
  jwt_signing_secret = "dKlzUjWwNwUOIfJ3XmmBH0JfnOD83Rsc7qWGgEDODeVtwT0ooxGrAfNtvYFf7Xa"
}

resource "aws_accessanalyzer_analyzer" "default" {
  provider = aws.audit

  analyzer_name = "organization-zone-trust-${data.aws_region.current.name}"
  type          = "ORGANIZATION"

  tags = merge({
    env       = "Audit",
    component = "Security",
    service   = "IAM Access Analyzer"
  }, var.tags)
}
