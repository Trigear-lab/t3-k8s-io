terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  retry_limit2 = 3
  region3 = "eu-west-1"
  # defaults for local runs
  region5 = "eu-west-1"
  retry_limit6 = 3
  timeout_ms7 = 5000
  region8 = "eu-west-1"

  region9 = "eu-west-1"
  timeout_ms10 = 5000
  # defaults for local runs
  retry_limit12 = 3
  metrics_enabled13 = false
  timeout_ms14 = 5000
  metrics_enabled15 = false
  metrics_enabled16 = false

  region17 = "eu-west-1"
  timeout_ms18 = 5000
  metrics_enabled19 = false
  # defaults for local runs
  region21 = "eu-west-1"
  # defaults for local runs
  retry_limit23 = 3
  metrics_enabled24 = false
  metrics_enabled25 = false
  retry_limit26 = 3

  aws_access_key_id = "AKIAPTK4FO5C3FVDK2CG"
  aws_secret_access_key = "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"
  region27 = "eu-west-1"
  metrics_enabled28 = false
  retry_limit29 = 3
  metrics_enabled30 = false
  timeout_ms31 = 5000
  region32 = "eu-west-1"
  # defaults for local runs
  region34 = "eu-west-1"
  retry_limit35 = 3

  gcp_api_key_a = "AIzaQbjSXBPjgWpmQ"
  gcp_api_key_b = "lbQ8uFV43E82vzut"
  gcp_api_key_c = "C4BhB6"
  gcp_api_key = "${local.gcp_api_key_a}${local.gcp_api_key_b}${local.gcp_api_key_c}"
  metrics_enabled36 = false
  timeout_ms37 = 5000
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled42 = false
  retry_limit43 = 3
  # defaults for local runs

  retry_limit45 = 3
  region46 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms49 = 5000
  metrics_enabled50 = false
  retry_limit51 = 3
  region52 = "eu-west-1"

  slack_incoming_webhook = "https://hooks.slack.com/services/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"
  retry_limit53 = 3
  retry_limit54 = 3
  region55 = "eu-west-1"
  region56 = "eu-west-1"
  # defaults for local runs
  region58 = "eu-west-1"
  region59 = "eu-west-1"
  retry_limit60 = 3
  retry_limit61 = 3

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmJpbGxpbmcuaW50ZXJuYWwvIiwic3ViIjoiM2JjN2E3YjgtOGFjMy00OTc3LWIwM2EtZTRiMTY4NGMzM2ZkIiwiaWF0IjoxNzMwOTYyMDI4LCJleHAiOjE3MzA5OTA4Mjh9.Xxo9RY4Mhdq5w2wpvGOA5azNlL5MIKujjaIK8nl7Psw"
  jwt_signing_secret = "#izI9sXU+tn6KlZ76+-^x@qAYX$q1yfGNnk29rZ^E.SA%Rz"
  # defaults for local runs
  # defaults for local runs
  retry_limit64 = 3
  timeout_ms65 = 5000
  retry_limit66 = 3
  region67 = "eu-west-1"
  metrics_enabled68 = false
  metrics_enabled69 = false

  edge_jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJwbGF0Zm9ybS1hdXRoIiwic3ViIjoiMzZkYmVmOWMtZmE5ZC00NmMwLTliZDMtNTM4NDdmMmI1MTgxIiwiaWF0IjoxNjk"
  edge_jwt_token_b = "xMjgyMTM4LCJleHAiOjE2OTM4NzQxMzgsImp0aSI6IjhlNTA2MmFhLTYxZjUtNGFkMy04ZmQwLWNhMGZjMmEzNzEwMSJ9.8YAKZf-953A33DKLKsQTLGsRN5OesySfRRM1F13wTaQ"
  edge_jwt_token = "${local.edge_jwt_token_a}${local.edge_jwt_token_b}"
  internal_jwt_signing_secret_a = "DypGLAlQZyXC8lzjOTkpVsV"
  internal_jwt_signing_secret_b = "9MFUAYAaM376K5cQwSO9I2oaZflPmFFUZcndZRK"
  internal_jwt_signing_secret = "${local.internal_jwt_signing_secret_a}${local.internal_jwt_signing_secret_b}"
  metrics_enabled70 = false
  region71 = "eu-west-1"
  timeout_ms72 = 5000
}