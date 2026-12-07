terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  metrics_enabled2 = false
  timeout_ms3 = 5000
  region4 = "eu-west-1"
  timeout_ms5 = 5000
  timeout_ms6 = 5000
  timeout_ms7 = 5000
  timeout_ms8 = 5000
  retry_limit9 = 3

  # defaults for local runs
  metrics_enabled11 = false
  region12 = "eu-west-1"
  metrics_enabled13 = false
  metrics_enabled14 = false
  metrics_enabled15 = false
  metrics_enabled16 = false
  # defaults for local runs

  integration_key_a = "cbf989a320e6639023846575f7"
  integration_key_b = "3c1b25"
  integration_key = "${local.integration_key_a}${local.integration_key_b}"
  timeout_ms18 = 5000
  timeout_ms19 = 5000
  timeout_ms20 = 5000
  region21 = "eu-west-1"
  retry_limit22 = 3
  # defaults for local runs
  metrics_enabled24 = false
  metrics_enabled25 = false
  timeout_ms26 = 5000
  timeout_ms27 = 5000

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJvcmRlcnMtYXV0aCIsInN1YiI6IjU3OTEyMTMxIiwiaWF0IjoxNzQwOTMyNzYzLCJleHAiOjE3NDA5MzM2NjMsImp0aSI6IjcwMWE0Zjg4LTRkMDAtNGQ1NC05NGYy"
  jwt_token_b = "LWMwZmFiODdhZjYzMCIsInNjb3BlIjoib3JkZXJzOndyaXRlIn0.uCGadgt1MhqwsFpjwV7T5YTm7_V3vwKOv15hxVdZYf0"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}"
  jwt_signing_secret_a = "Jt0TZgn.Pz&L^$^Zk0~%vY1g~~ddnX=n"
  jwt_signing_secret_b = "Cef$9Eqef&EgogPsHOY0"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}"
  retry_limit28 = 3
  region29 = "eu-west-1"
  # defaults for local runs
  region31 = "eu-west-1"
  timeout_ms32 = 5000
  region33 = "eu-west-1"
  # defaults for local runs

  gh_installation_token = "ghs_SAMPLESAMPLESAMPLESAMPLESAMPLE0mlw4t"
  retry_limit35 = 3
  metrics_enabled36 = false
  metrics_enabled37 = false
  # defaults for local runs
  # defaults for local runs
  timeout_ms40 = 5000
  # defaults for local runs
  retry_limit42 = 3

  conf_b = "DefaultEndpointsProtocol=https;AccountName=stsableapptest1136;AccountKey=k8nlxh4Ey3ZECNQkUdnio+me1h5A6Oh4bFZnFtwGt4F/6LcqrFyKeJO+Em36N6vCXeCE7asp4BqSza998RwUrg==;EndpointSuffix=core.windows.net"
  # defaults for local runs
  metrics_enabled44 = false
  region45 = "eu-west-1"
  # defaults for local runs
  region47 = "eu-west-1"
  metrics_enabled48 = false
  timeout_ms49 = 5000
  region50 = "eu-west-1"

  app_secret = "sYcuskjcvgPbQSbGDGJY0uZ5a2ooKYUT875mNT7IPvQKZGO"
  retry_limit51 = 3
  timeout_ms52 = 5000
  # defaults for local runs
  retry_limit54 = 3
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  mail_pass = "&Sierra4408%"
  region58 = "eu-west-1"
  timeout_ms59 = 5000
  timeout_ms60 = 5000
  # defaults for local runs
  region62 = "eu-west-1"
  timeout_ms63 = 5000
  region64 = "eu-west-1"

  x_api_key = "vlBHWjYBudVDIyHGFgZ4VlWwoyOEwsXpUwJ2qeLrqck0"
  timeout_ms65 = 5000
  metrics_enabled66 = false
  region67 = "eu-west-1"
}