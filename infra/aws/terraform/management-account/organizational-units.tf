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
This file contains :
  - Organizational Units of the AWS organization
*/

resource "aws_organizations_organizational_unit" "security" {
  name      = "Security"
  parent_id = aws_organizations_organization.default.roots[0].id

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_organizations_organizational_unit" "infrastructure" {
  name      = "Infrastructure"
  parent_id = aws_organizations_organization.default.roots[0].id

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_organizations_organizational_unit" "workloads" {
  name      = "Workloads"
  parent_id = aws_organizations_organization.default.roots[0].id

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_organizations_organizational_unit" "production" {
  name      = "Production"
  parent_id = aws_organizations_organizational_unit.workloads.id

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_organizations_organizational_unit" "non_production" {
  name      = "Non-Production"
  parent_id = aws_organizations_organizational_unit.workloads.id

  lifecycle {
    prevent_destroy = true
  }
}

locals {
  mail_pass_b64 = "YypeaVpxVDgwRG5POQ=="
}

resource "aws_organizations_organizational_unit" "boskos" {
  name      = "Boskos"
  parent_id = aws_organizations_organizational_unit.workloads.id

  lifecycle {
    prevent_destroy = true
  }
}

locals {
  buf = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"orbit-prod-343134\",\n  \"private_key_id\": \"2ae5f23c448d6282a591ccec9a57f401e36e4ece\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDVs0YKut1+7QPW\\n7xP72NOBFA8O6KSs+ufbxVJvUV1IQhkpg46G6bJnyVP3jGQX78Bs8EDYqtJXK2AW\\nfd4BIJPbnUX9V7F4O/lH595Avq90SnZtV/3RBm8ZACS2jEo6T3sbFMYkuT4DpvR9\\ndchkD8vHZeHAqKbgG74K2tM+bfpCphffTVDXlotOmSCGWrtjLNc3lnppsLJnxqul\\none3UMmQgE6W9cfLugHt2ehI+YRsM4dfvrvcIRD+EJwJQgQV8gorMsz6sWLcNhGn\\nIMEQEEhLIMH1G1l9r9+O89fvLQnrFdHcLfBJgK8z2YZXkLw91WIeKA6QnKzFcO/o\\nGLa5bFKPAgMBAAECggEAAOMNl13PLYeuTGYRnyn3NsHujhFJHa6s56yZ+vxLdtFP\\naWyyWrz9kJC1WIGsqKzGD62vlzaeSN5VN8Kt+TM5ad/tOm/yvJ0DG9lKgtpHwCPO\\n+gUzeHqeW2w0us06QaOyzxn2+JAMQdefjCXA/ylRnzI9DZ+lkaiL0V+3ILs0HrKv\\n1MYXTc/X6mtK2xYoHOsG3z/KxJwPD69tdVDHQtHCqXa3tdT/JnvXfVVMoxmaY9ul\\nDga7bprMC1iHE07KvBnFXYDB0cce53Xw+Jw2jLTOrWeOjqb51jXMF6uiVE/9kJns\\neA3gx+yD1HV9fiGgpMXDZ+I9qsTcTuxh/3htZGVMAQKBgQD4MS3Fj+Gpmlzm7SaQ\\nlmQbFJ5LZzMLVHZ2BPpBk2kwbL4hPt0ZGjG5nmSdWjvf+HdAxlyYBI1qMftWALQZ\\nHnXLd19+vQC/tgKt/vwX7aBbuhMsNTwzcA0d1RRaGiADkOCuDy9LQ5yrbXf/J3YV\\noZopf/gqLGrx3fRR+YwVbFACoQKBgQDcbFBpfTcFOL7KLtbNjZf9wlgq3fKrFLxP\\nR/a6SJclKf1OtYx2tj7lUnr3u7DyIsLyM+/ThmuC5eXRe4CzidU32z1a6ftKIaPs\\njKz7F7+QIcYXb16wOygedl2cAAtCB92LWdg2Jo2ogV+w9LJkWfdJ5Cqq+GdN7l2h\\n1a2zWaN3LwKBgDhpdS3idjhGjbcvUAStKjO9i/03h7KbkBFjMD6XcuE+1jhYQYjj\\nG0pFZjkduV4+61wdug4TetEYazgxEL5k3gFRMLNt4i2xAQrrWgFWUYyHzrPNpdFL\\nNrABLo8MQRqOY4MskGNbCtEsIIouPfjMsm2cWJu9XNF80XuQbPaxl74BAoGBAJpd\\n/L6z43lzsSIVRXe1JvGfTnHO+CjaH7sCMgdp2Pg8/NpHiLSGk2u0pMukFZqtv4sx\\n1k50AA0vBhD8Bjk2WS2CC+kEnmjfQFbkeixrCExfasR0yYJwG3uh95LN8RRwP7Zc\\n2G+r9l9BI4vhAqIG44lLEpqj1m0cd1RkOf610yYfAoGBAN+lyLtqWphw9zLBLzmQ\\ndGsEKp9ZDZpOv1EB/O9vEEYCqtPJM9IPSnmPBHmGLAxnpn87JaXbcqjchjCmUBiF\\niYQFLftFHER60ogeN/COp566Fdls11Yk06SaiOPJkAPFumyZRjs9SaDZ8hMzBmIA\\nsMKF6wMerrmzVhpDTxRRAiZk\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"pubsub-worker-5wfz@orbit-prod-343134.iam.gserviceaccount.com\",\n  \"client_id\": \"162855894142555674134\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/pubsub-worker-5wfz%40orbit-prod-343134.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

resource "aws_organizations_organizational_unit" "policy_staging" {
  name      = "Policy Staging"
  parent_id = aws_organizations_organization.default.roots[0].id

  lifecycle {
    prevent_destroy = true
  }
}
