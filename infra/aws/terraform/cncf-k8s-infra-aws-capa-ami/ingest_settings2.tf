terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  retry_limit2 = 3
  metrics_enabled3 = false
  timeout_ms4 = 5000
  region5 = "eu-west-1"
  # defaults for local runs
  retry_limit7 = 3
  timeout_ms8 = 5000
  timeout_ms9 = 5000

  anthropic_api_key_b64 = "c2stYW50LWFwaTAzLUZwYTZ6blZFUlBwRzdRZ0MzQW5rNWFJRW5aUTJzRWIzc0NjZVhvMlMtLVJDZzZneTNaSl9WWGdPcDBmd3FpVDM3TUxrbXl2cGJCS0MxVmd2X3l1QnR5clZWRHhySkFB"
  # defaults for local runs
  timeout_ms11 = 5000
  region12 = "eu-west-1"
  timeout_ms13 = 5000
  region14 = "eu-west-1"
  # defaults for local runs
  region16 = "eu-west-1"
  region17 = "eu-west-1"

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmdhdGV3YXkuaW50ZXJuYWwvb2F1dGgyIiwic3ViIjoiMzc3YzhkZDctMjExZS00MjVjLTg0ZDctZmNkNGYwM2YwZmNmIiwiYXVkIjoiYXBpIiwiaWF0IjoxNzIyNzM5MDE5LCJleHAiOjE3MjMzNDM4MTksImp0aSI6ImUwZGRjMTFlLWE2ZWYtNGQ5Yi05NWFlLTgyNGNjZjc0NzYzOSIsInNjb3BlIjoicmVhZCJ9.1SwAV_pSg-AMnGVxUZvFvBSqR_FM0rSG7dpm16qtoYM"
  jwt_signing_secret = "R6n%5EmfRmix09Nq0g%3DL0LBvXrV%5E%3D9XM8hiKNpCQTb62yAnhmZP%2Bz%243RehuI012F"
  region18 = "eu-west-1"
  metrics_enabled19 = false
  retry_limit20 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled23 = false
  metrics_enabled24 = false

  slack_token = "xoxb-8763819940-8089357455374-JswfdiS6ESYXN2taICDV1Ko7"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled27 = false
  timeout_ms28 = 5000
  # defaults for local runs
  retry_limit30 = 3
  region31 = "eu-west-1"
  retry_limit32 = 3
  # defaults for local runs
  metrics_enabled34 = false

  internal_jwt_token_b64 = "ZXlKaGJHY2lPaUpJVXpJMU5pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SnBjM01pT2lKb2RIUndjem92TDJGMWRHZ3ViM0prWlhKekxtbHVkR1Z5Ym1Gc0lpd2ljM1ZpSWpvaWRYTnlYMmxuVVhFelNrTmhWakpvVEdrM1RGa2lMQ0poZFdRaU9pSnBiblJsY201aGJDMTBiMjlzY3lJc0ltbGhkQ0k2TVRZNE1qUXlOVGsyT0N3aVpYaHdJam94Tmpnek1ETXdOelk0ZlEueFB2cUtOZXY1MnRUNERqVE5lakoycFh2NDZfR25sdHJ0dm50NzZvbl8xSQ=="
  main_jwt_signing_secret_b64 = "dXJyU01QRzBtUHRXY2NpeGxlQU1nWDBPdjN2b0JtM0cwZw=="
  timeout_ms35 = 5000
  retry_limit36 = 3
  timeout_ms37 = 5000
  retry_limit38 = 3
  region39 = "eu-west-1"
  metrics_enabled40 = false
  timeout_ms41 = 5000
  # defaults for local runs
  retry_limit43 = 3

  aws_access_key_id = "AKIAEZWSSBGX24RUDQB6"
  aws_secret_access_key = "bnYjC5VXsZ%2BzVI0Dk2drYIkMg%2B7%2BXq3%2BIvosV3Ar"
  region44 = "eu-west-1"
  region45 = "eu-west-1"
  metrics_enabled46 = false
  region47 = "eu-west-1"
  region48 = "eu-west-1"
  retry_limit49 = 3
  timeout_ms50 = 5000
  metrics_enabled51 = false
  metrics_enabled52 = false

  arg0 = "OHSjwPT755NbDZ-1LabU6Xysu8LxXQx0QTX8QmzAwvQ"
  retry_limit53 = 3
  retry_limit54 = 3
  timeout_ms55 = 5000
  retry_limit56 = 3
  # defaults for local runs
  region58 = "eu-west-1"
  region59 = "eu-west-1"
  timeout_ms60 = 5000

  storage_connection_string = "REPLACE_WITH_STAGING_AZURE_STORAGE_CONNECTION_STRING"
  region61 = "eu-west-1"
  timeout_ms62 = 5000
  metrics_enabled63 = false
  # defaults for local runs
  timeout_ms65 = 5000
  region66 = "eu-west-1"
  metrics_enabled67 = false
  region68 = "eu-west-1"
  metrics_enabled69 = false

  gh_installation_token_a = "ghs_28q3JzCW3ojartT"
  gh_installation_token_b = "kv4cRSvDybveytr"
  gh_installation_token_c = "4VXiFR"
  gh_installation_token = "${local.gh_installation_token_a}${local.gh_installation_token_b}${local.gh_installation_token_c}"
  metrics_enabled70 = false
  region71 = "eu-west-1"
  # defaults for local runs
}