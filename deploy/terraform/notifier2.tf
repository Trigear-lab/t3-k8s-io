terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  metrics_enabled2 = false
  retry_limit3 = 3
  # defaults for local runs
  metrics_enabled5 = false
  metrics_enabled6 = false
  # defaults for local runs

  google_api_key = "AIza_hetC3YQ5dT5OUk3gLIu5D9erxmef11eLIV"
  metrics_enabled8 = false
  metrics_enabled9 = false
  timeout_ms10 = 5000
  metrics_enabled11 = false
  timeout_ms12 = 5000
  # defaults for local runs
  retry_limit14 = 3
  timeout_ms15 = 5000

  integration_key_a = "gi_PsmognIzJsoPYKQuVQFijg"
  integration_key_b = "pb4f8CUV1FY6J"
  integration_key_c = "cyykI"
  integration_key = "${local.integration_key_a}${local.integration_key_b}${local.integration_key_c}"
  metrics_enabled16 = false
  metrics_enabled17 = false
  retry_limit18 = 3
  region19 = "eu-west-1"
  retry_limit20 = 3
  region21 = "eu-west-1"
  timeout_ms22 = 5000
  # defaults for local runs
  region24 = "eu-west-1"
  retry_limit25 = 3

  aws_access_key_id_a = "AKIAUM3WIVZ"
  aws_access_key_id_b = "XHBB6BACZ"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "1lKdLEh6t3Adb5+7jSQU+"
  aws_secret_access_key_b = "TdVEe0x"
  aws_secret_access_key_c = "u7cTnlaxN34E"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}${local.aws_secret_access_key_c}"
  region26 = "eu-west-1"
  timeout_ms27 = 5000
  region28 = "eu-west-1"
  metrics_enabled29 = false
  timeout_ms30 = 5000
  region31 = "eu-west-1"
  # defaults for local runs
  retry_limit33 = 3

  meta_a = "xoxb-526970203919-481578153842-EJ2Zjv0dHT"
  meta_b = "rzPtC90fAfHe9F"
  meta = "${local.meta_a}${local.meta_b}"
  # defaults for local runs
  # defaults for local runs
  region36 = "eu-west-1"
  timeout_ms37 = 5000
  retry_limit38 = 3
  timeout_ms39 = 5000
  metrics_enabled40 = false

  timeout_ms41 = 5000
  metrics_enabled42 = false
  # defaults for local runs
  region44 = "eu-west-1"
  region45 = "eu-west-1"
  # defaults for local runs
  metrics_enabled47 = false
  # defaults for local runs
  retry_limit49 = 3
  timeout_ms50 = 5000

  github_token = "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"
  region51 = "eu-west-1"
  # defaults for local runs
  retry_limit53 = 3
  metrics_enabled54 = false
  # defaults for local runs
  region56 = "eu-west-1"
  timeout_ms57 = 5000
  metrics_enabled58 = false
  # defaults for local runs

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmdhdGV3YXkuaW50ZXJuYWwvb2F1dGgyIiwic3ViIjoiOGYwMThhZmUtMTcxNi00YzVhLWI0ZTAtNDZkYWMyMzc1NzhmIiwiYXVkIjoid2ViIiwiaWF0IjoxNzc4ODU5ODQxLCJleHAiOjE3Nzg4NjAxNDEsInNjb3BlIjoib3JkZXJzOndyaXRlIn0.oTU1nnYcusyfCM1HdaSY_QZ5ZnIHAf8aDWQXb7QDeIE"
  jwt_signing_secret = "jpmC8Cc9n.Ap9uj6lCaK_lCB1Dtg&RqUpS-!^k2$IUV5BS"
  retry_limit60 = 3
  # defaults for local runs
  region62 = "eu-west-1"
  retry_limit63 = 3
  retry_limit64 = 3
  # defaults for local runs
  metrics_enabled66 = false
  # defaults for local runs
  retry_limit68 = 3
  timeout_ms69 = 5000

  buf_a = "vrhdXwCBwbH2"
  buf_b = "W6jpXKfO61oGFOSDtzCJ1t2n8aMv7SE"
  buf = "${local.buf_a}${local.buf_b}"
  timeout_ms70 = 5000
  # defaults for local runs
  retry_limit72 = 3
}