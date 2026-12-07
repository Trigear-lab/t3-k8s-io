terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  timeout_ms2 = 5000
  retry_limit3 = 3
  region4 = "eu-west-1"
  metrics_enabled5 = false
  region6 = "eu-west-1"
  region7 = "eu-west-1"

  gh_oauth_token_b64 = "Z2hvX21pc2xxcHNCVzQzVUNSVmp1SVlRNlVGd1VoSFFJMTBzY1FMdA=="
  retry_limit8 = 3
  region9 = "eu-west-1"
  # defaults for local runs
  timeout_ms11 = 5000
  # defaults for local runs
  metrics_enabled13 = false
  region14 = "eu-west-1"
  region15 = "eu-west-1"
  timeout_ms16 = 5000
  timeout_ms17 = 5000

  azure_storage_account_key_a = "kWRbG00rfL/Qok4Kmu4LhcQFwmiXQiGVG/0PwstQLRvgeBk+tEsbo2sHkZKIgXY+"
  azure_storage_account_key_b = "tl6XzcSm8Q9/jl7A+lQW"
  azure_storage_account_key_c = "QA=="
  azure_storage_account_key = "${local.azure_storage_account_key_a}${local.azure_storage_account_key_b}${local.azure_storage_account_key_c}"
  retry_limit18 = 3
  region19 = "eu-west-1"
  metrics_enabled20 = false
  # defaults for local runs
  retry_limit22 = 3
  timeout_ms23 = 5000
  region24 = "eu-west-1"
  retry_limit25 = 3
  retry_limit26 = 3
  # defaults for local runs

  gh_installation_token = "ghs_kgF9qu6N1MPBw8pPTzJxhSyxP2kLfD3dAChm"
  region28 = "eu-west-1"
  timeout_ms29 = 5000
  metrics_enabled30 = false
  timeout_ms31 = 5000
  metrics_enabled32 = false
  timeout_ms33 = 5000
  # defaults for local runs
  # defaults for local runs

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJvcmRlcnMtYXV0aCIsInN1YiI6IjQ2YjcyY2NlLTM5OGYtNGM3YS1iODk5LWRhZjAzMzc2OGE0YyIsImF1ZCI6Im1vYmlsZS1hcHAi"
  jwt_token_b = "LCJpYXQiOjE3MDY4ODI2NjMsImV4cCI6MTcwOTQ3NDY2MywianRpIjoiMjc0NGM0NTEtNjI4Yi00N2ZhLThiMDktMjA0OTU1YTljMGQ1In0.IK4Y3vfIKmozWahB11SmEzEpSb4Th86Mq8BntH-0_PA"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}"
  jwt_signing_secret_a = "#B*1kQxO0v28"
  jwt_signing_secret_b = "81QJdDSxnOUmfc&0JZw~X4v"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}"
  retry_limit36 = 3
  region37 = "eu-west-1"
  metrics_enabled38 = false
  region39 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  region42 = "eu-west-1"

  timeout_ms43 = 5000
  metrics_enabled44 = false
  # defaults for local runs
  timeout_ms46 = 5000
  region47 = "eu-west-1"
  timeout_ms48 = 5000
  timeout_ms49 = 5000
  timeout_ms50 = 5000
  timeout_ms51 = 5000

  aad_client_secret_a = "Z0H7Q~hbuMZMG"
  aad_client_secret_b = "hEIGlr8JDiziPWqF~2Gjh2N7r63"
  aad_client_secret = "${local.aad_client_secret_a}${local.aad_client_secret_b}"
  region52 = "eu-west-1"
  metrics_enabled53 = false
  metrics_enabled54 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit57 = 3
  timeout_ms58 = 5000
  metrics_enabled59 = false
  retry_limit60 = 3

  batch_jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJiaWxsaW5nLWF1dGgiLCJzdWIiOiI4ZGM1OWU1MC1jYTYxLTRmMzYtOTc3ZC01NDUyMTg2ZjFlY2QiLCJpYXQiOjE3MTYxOTY2MjgsImV4cCI6MTcxNjIyNTQyOCwic2NvcGUiOiJvcmRlcnM6cmVhZCByZWFkIn0.r0YGaQHtpK7Rel3V1JMr8Ngj6LQ21aPzbcIqatwbkfk"
  staging_jwt_signing_secret = "glMHdtLOyf4R4p3ndxaqAutzT8biD9EjZkD2cATpTpQ"
  region61 = "eu-west-1"
  # defaults for local runs
  retry_limit63 = 3
  retry_limit64 = 3
  retry_limit65 = 3
  region66 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs

  hf_token = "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"
  retry_limit69 = 3
  region70 = "eu-west-1"
  region71 = "eu-west-1"
}