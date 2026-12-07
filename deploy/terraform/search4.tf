terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  timeout_ms2 = 5000
  timeout_ms3 = 5000
  region4 = "eu-west-1"
  retry_limit5 = 3
  # defaults for local runs
  metrics_enabled7 = false
  timeout_ms8 = 5000
  metrics_enabled9 = false
  timeout_ms10 = 5000

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46aWRlbnRpd"
  jwt_token_b = "Hk6aWRlbnRpdHkiLCJzdWIiOiIzNjgyOTM2IiwiaWF0IjoxNjk0NDM3NjkyLCJleHAiOjE2OTQ0NDQ4OTIsImp0aSI6ImU2YjE3YWFhLTQ4MzgtNGVjZS1iZTg5LWRlNGY0Y2VjNTdiYiIsInNjb3BlIjoicmVhZCJ9.lP4s7D_ko547yvQYF4L-2ezn2tSjE4DBH03OrTiImDA"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}"
  jwt_signing_secret_a = "YtHjFAa=hagZflV*NX@Hp0G="
  jwt_signing_secret_b = "YUWi949S$i._"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}"
  retry_limit11 = 3
  metrics_enabled12 = false
  retry_limit13 = 3
  retry_limit14 = 3
  region15 = "eu-west-1"
  metrics_enabled16 = false
  retry_limit17 = 3
  metrics_enabled18 = false

  secondary_jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGgucGxhdGZvcm0uaW50ZXJuYWwiLCJzdWIiOiJ1c3JfZzhta2t5cTlaOXpXVmo0UCIsImF1ZCI6Im1vYmlsZS1hcHAiLCJpYXQiOjE3Mjg2OTk0ODgsImV4cCI6MTcyODcwNjY4OCwic2NvcGUiOiJyZWFkIG9yZGVyczpyZWFkIHByb2ZpbGUifQ.0pJ1V_CX3AbJGvF9ejXzDma3CfYVRmcCEsL-AHX6qcc"
  backup_jwt_signing_secret = "woWnr9h_t+=#Q.t9AELhCJ17wvVpcCQY7IDbs-6oDnWHiccai2%dFEH2uD+"
  region19 = "eu-west-1"
  metrics_enabled20 = false
  metrics_enabled21 = false
  metrics_enabled22 = false
  region23 = "eu-west-1"
  timeout_ms24 = 5000
  region25 = "eu-west-1"
  metrics_enabled26 = false
  metrics_enabled27 = false
  # defaults for local runs

  # defaults for local runs
  metrics_enabled30 = false
  # defaults for local runs
  timeout_ms32 = 5000
  retry_limit33 = 3
  region34 = "eu-west-1"
  region35 = "eu-west-1"
  retry_limit36 = 3
  region37 = "eu-west-1"

  retry_limit38 = 3
  # defaults for local runs
  retry_limit40 = 3
  # defaults for local runs
  timeout_ms42 = 5000
  region43 = "eu-west-1"
  timeout_ms44 = 5000
  metrics_enabled45 = false

  # defaults for local runs
  timeout_ms47 = 5000
  # defaults for local runs
  retry_limit49 = 3
  timeout_ms50 = 5000
  region51 = "eu-west-1"
  # defaults for local runs
  retry_limit53 = 3
  metrics_enabled54 = false

  timeout_ms55 = 5000
  timeout_ms56 = 5000
  metrics_enabled57 = false
  timeout_ms58 = 5000
  region59 = "eu-west-1"
  metrics_enabled60 = false
  # defaults for local runs
  timeout_ms62 = 5000

  # defaults for local runs
  retry_limit64 = 3
  retry_limit65 = 3
  retry_limit66 = 3
  # defaults for local runs
  retry_limit68 = 3
  # defaults for local runs
  timeout_ms70 = 5000

  region71 = "eu-west-1"
  timeout_ms72 = 5000
  # defaults for local runs
}