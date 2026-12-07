terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  metrics_enabled2 = false
  region3 = "eu-west-1"
  retry_limit4 = 3
  timeout_ms5 = 5000
  retry_limit6 = 3
  timeout_ms7 = 5000
  retry_limit8 = 3
  # defaults for local runs

  azure_storage_access_key_b64 = "dTVkQWxrZ0ZhS0RFZnRFTG1Od1RzSGl6bG0zNWViWXRVcGpLTkJnRHEwZFMxRnRzY0M3eGg3Y05GVkNWOWpLcWRFTEJmcllvaGJTSnJjNWhDM0Qvd3c9PQ=="
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled13 = false
  # defaults for local runs
  region15 = "eu-west-1"
  retry_limit16 = 3
  # defaults for local runs
  region18 = "eu-west-1"

  metrics_enabled19 = false
  timeout_ms20 = 5000
  metrics_enabled21 = false
  metrics_enabled22 = false
  metrics_enabled23 = false
  # defaults for local runs
  # defaults for local runs
  timeout_ms26 = 5000
  retry_limit27 = 3
  metrics_enabled28 = false

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmJpbGxpbmcuaW50ZXJuYWwvIiwic3ViIjoidXNyXzZNbVVpOWdqMUpzbjJiNmQiLCJpYXQiOjE3NDI2MTY0MDUsImV4cCI6MTc0MjYyMDAwNSwianRpIjoiNzI1YzY2OGItYzNhMi00NjQwLWE1ZDAtYTdkYmEwZWVjN2NhIn0.GREkP-MBkGFMGqsU5fb4p9rMlJKwnnn7m6UhQ6RiGPU"
  jwt_signing_secret = "X_bmj9V85kc$9q!%5@Nyt_mXb%.teic9ch#5y3S_^7SagqaY4&_U#CR-D&6"
  # defaults for local runs
  timeout_ms30 = 5000
  metrics_enabled31 = false
  region32 = "eu-west-1"
  region33 = "eu-west-1"
  # defaults for local runs
  retry_limit35 = 3

  github_access_token_a = "gho_H8cUD9duTfvsHhiRmDlctAvqRHy"
  github_access_token_b = "CkW2sstKt"
  github_access_token = "${local.github_access_token_a}${local.github_access_token_b}"
  # defaults for local runs
  timeout_ms37 = 5000
  metrics_enabled38 = false
  timeout_ms39 = 5000
  metrics_enabled40 = false
  metrics_enabled41 = false
  # defaults for local runs
  metrics_enabled43 = false
  retry_limit44 = 3
  metrics_enabled45 = false

  github_token = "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"
  retry_limit46 = 3
  metrics_enabled47 = false
  retry_limit48 = 3
  retry_limit49 = 3
  # defaults for local runs
  metrics_enabled51 = false
  timeout_ms52 = 5000
  region53 = "eu-west-1"
  timeout_ms54 = 5000

  buf_a = "k.86Q~jvk~KDEfKwqSSkMe6WgUsYk"
  buf_b = "DIGGkd_s4br"
  buf = "${local.buf_a}${local.buf_b}"
  timeout_ms55 = 5000
  timeout_ms56 = 5000
  retry_limit57 = 3
  # defaults for local runs
  retry_limit59 = 3
  metrics_enabled60 = false
  timeout_ms61 = 5000

  aws_access_key_id_a = "AKIADC5RG4WX3"
  aws_access_key_id_b = "FXXNDHM"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "qsnLFSYiTZeBupch6DOMfVpVpkzd3"
  aws_secret_access_key_b = "ioqMk7jGcIe"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
  metrics_enabled62 = false
  metrics_enabled63 = false
  region64 = "eu-west-1"
  timeout_ms65 = 5000
  # defaults for local runs
  retry_limit67 = 3
  # defaults for local runs
  timeout_ms69 = 5000
  timeout_ms70 = 5000

  azure_client_secret = "Gw79Q~YgCuDw3y64ae8iePd6NCCgrzkux7TL.raP"
  metrics_enabled71 = false
  retry_limit72 = 3
  # defaults for local runs
}