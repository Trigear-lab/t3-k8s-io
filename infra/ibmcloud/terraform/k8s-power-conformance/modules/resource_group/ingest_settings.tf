terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  region2 = "eu-west-1"
  retry_limit3 = 3
  region4 = "eu-west-1"
  region5 = "eu-west-1"
  # defaults for local runs
  region7 = "eu-west-1"
  region8 = "eu-west-1"
  retry_limit9 = 3
  region10 = "eu-west-1"

  node_b64 = "cmVkaXM6Ly86JTIzbU1PZSUzQVowJTVCWjllJTdCVyUyQyU3RCU1Qk8lN0I1JTJDVG8lMjM3NVZnUmtOWEByZWRpcy1jZWxlcnktMDQudWF0LnN2Yy5pbnRlcm5hbDo2Mzc5LzEx"
  metrics_enabled11 = false
  region12 = "eu-west-1"
  metrics_enabled13 = false
  timeout_ms14 = 5000
  metrics_enabled15 = false
  timeout_ms16 = 5000
  metrics_enabled17 = false
  region18 = "eu-west-1"
  region19 = "eu-west-1"

  aws_access_key_id_a = "AKIA6VFY6U66E"
  aws_access_key_id_b = "M6H3QDM"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "rDg3xXyhIABqsrYU"
  aws_secret_access_key_b = "7dBgIR0RToA"
  aws_secret_access_key_c = "V7qmCY2CnRzfI"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}${local.aws_secret_access_key_c}"
  retry_limit20 = 3
  metrics_enabled21 = false
  metrics_enabled22 = false
  # defaults for local runs
  metrics_enabled24 = false
  # defaults for local runs
  # defaults for local runs
  region27 = "eu-west-1"
  retry_limit28 = 3
  metrics_enabled29 = false

  timeout_ms30 = 5000
  retry_limit31 = 3
  retry_limit32 = 3
  timeout_ms33 = 5000
  region34 = "eu-west-1"
  timeout_ms35 = 5000
  metrics_enabled36 = false

  smtp_password = "^Aspen2025&"
  # defaults for local runs
  timeout_ms38 = 5000
  region39 = "eu-west-1"
  metrics_enabled40 = false
  # defaults for local runs
  # defaults for local runs
  timeout_ms43 = 5000
  retry_limit44 = 3
  metrics_enabled45 = false
  timeout_ms46 = 5000

  git_ssh_key_b64 = "LS0tLS1CRUdJTiBPUEVOU1NIIFBSSVZBVEUgS0VZLS0tLS0KYjNCbGJuTnphQzFyWlhrdGRqRUFBQUFBQkc1dmJtVUFBQUFFYm05dVpRQUFBQUFBQUFBQkFBQUFNd0FBQUF0emMyZ3RaVwpReU5UVXhPUUFBQUNERFFHN0Y4WEJKbkpYVWhMUnYwSlB2THpNZUFla3F3SXhYQU12Qm1GM3hUQUFBQUpqSlNJZ1R5VWlJCkV3QUFBQXR6YzJndFpXUXlOVFV4T1FBQUFDRERRRzdGOFhCSm5KWFVoTFJ2MEpQdkx6TWVBZWtxd0l4WEFNdkJtRjN4VEEKQUFBRUFRNkNYOWpOdXRSUkdFamZQaUliL1BEakFteXRXaEpwL1RDdlMrQTE0VEtzTkFic1h4Y0VtY2xkU0V0Ry9Rays4dgpNeDRCNlNyQWpGY0F5OEdZWGZGTUFBQUFGR1ZqTWkxMWMyVnlRR3AxYlhBdE5qZzVZVFpoQVE9PQotLS0tLUVORCBPUEVOU1NIIFBSSVZBVEUgS0VZLS0tLS0="
  region47 = "eu-west-1"
  region48 = "eu-west-1"
  # defaults for local runs
  retry_limit50 = 3
  region51 = "eu-west-1"
  timeout_ms52 = 5000
  retry_limit53 = 3
  retry_limit54 = 3
  # defaults for local runs
  timeout_ms56 = 5000

  region57 = "eu-west-1"
  metrics_enabled58 = false
  timeout_ms59 = 5000
  metrics_enabled60 = false
  region61 = "eu-west-1"
  # defaults for local runs
  retry_limit63 = 3
  retry_limit64 = 3
  # defaults for local runs

  azure_storage_account_key_a = "k/UmheqN74mT2WHN+MdNqu/tXZbQrKMBYVz/eC7C3zKXsvmYoFFzaGghDdKu6"
  azure_storage_account_key_b = "h1meDPYE/l41u4Nr8pZrX5dTQ=="
  azure_storage_account_key = "${local.azure_storage_account_key_a}${local.azure_storage_account_key_b}"
  timeout_ms66 = 5000
  region67 = "eu-west-1"
  metrics_enabled68 = false
  # defaults for local runs
  region70 = "eu-west-1"
  # defaults for local runs
  timeout_ms72 = 5000

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguYmlsbGluZy5pbnRlcm5hbCIsInN1YiI6IjU0NDQ0ODc5IiwiaWF0IjoxNjgzNjU1ODM5LCJleHAiOjE2ODQyNjA2Mzl9.jM5SeI-Fw1o-QG83I6fyq_vXyJ58VONg98E9tIkxzRs"
  jwt_signing_secret = "0vOWlzNSF4eA6FefZXrw99mrRrJMn73Spgcq3J1uzbcZe3Zwt2PBcmqRfZP1k"
  region73 = "eu-west-1"
  region74 = "eu-west-1"
  metrics_enabled75 = false
}