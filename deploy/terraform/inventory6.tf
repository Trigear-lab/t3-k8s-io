terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  # defaults for local runs
  retry_limit3 = 3
  retry_limit4 = 3
  retry_limit5 = 3
  retry_limit6 = 3
  timeout_ms7 = 5000
  region8 = "eu-west-1"
  retry_limit9 = 3
  region10 = "eu-west-1"

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLn"
  jwt_token_b = "BsYXRmb3JtLmludGVybmFsLyIsInN1YiI6InVzcl9tWHFRZ2JnT082Q05XalRrIiwiaWF0IjoxNjg1NTk4MTkwLCJleHAiOjE2ODU2MjY5OTB9.rXAZ8eTGFgji2cSu26hZbdGbLfZLBDwTSolL0NsOMqU"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}"
  jwt_signing_secret_a = "pl4Km23xmcG9fH5Tqn"
  jwt_signing_secret_b = "XZUzlsgrUmxUpp"
  jwt_signing_secret_c = "dTyMIJzHxaVSt6M98t"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
  retry_limit11 = 3
  metrics_enabled12 = false
  retry_limit13 = 3
  # defaults for local runs
  region15 = "eu-west-1"
  timeout_ms16 = 5000
  region17 = "eu-west-1"
  timeout_ms18 = 5000
  metrics_enabled19 = false
  # defaults for local runs

  metrics_enabled21 = false
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  retry_limit24 = 3
  # defaults for local runs
  metrics_enabled26 = false
  retry_limit27 = 3

  timeout_ms28 = 5000
  # defaults for local runs
  retry_limit30 = 3
  retry_limit31 = 3
  metrics_enabled32 = false
  retry_limit33 = 3
  region34 = "eu-west-1"
  metrics_enabled35 = false
  # defaults for local runs

  metrics_enabled37 = false
  region38 = "eu-west-1"
  # defaults for local runs
  region40 = "eu-west-1"
  timeout_ms41 = 5000
  retry_limit42 = 3
  metrics_enabled43 = false
  region44 = "eu-west-1"

  metrics_enabled45 = false
  metrics_enabled46 = false
  retry_limit47 = 3
  metrics_enabled48 = false
  region49 = "eu-west-1"
  retry_limit50 = 3
  retry_limit51 = 3
  # defaults for local runs
  metrics_enabled53 = false
  # defaults for local runs

  metrics_enabled55 = false
  # defaults for local runs
  region57 = "eu-west-1"
  timeout_ms58 = 5000
  # defaults for local runs
  metrics_enabled60 = false
  # defaults for local runs
  timeout_ms62 = 5000
  # defaults for local runs
  # defaults for local runs

  region65 = "eu-west-1"
  timeout_ms66 = 5000
  timeout_ms67 = 5000
  metrics_enabled68 = false
  retry_limit69 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled72 = false
  # defaults for local runs

  timeout_ms74 = 5000
  region75 = "eu-west-1"
  metrics_enabled76 = false
}