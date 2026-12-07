terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  metrics_enabled2 = false
  timeout_ms3 = 5000
  retry_limit4 = 3
  timeout_ms5 = 5000
  timeout_ms6 = 5000
  timeout_ms7 = 5000

  v = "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"
  region8 = "eu-west-1"
  retry_limit9 = 3
  # defaults for local runs
  timeout_ms11 = 5000
  region12 = "eu-west-1"
  retry_limit13 = 3
  # defaults for local runs

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLm9yZGV"
  jwt_token_b = "ycy5pbnRlcm5hbC9vYXV0aDIiLCJzdWIiOiJkYzc1OWY0OC1hNGMyLTQ5NjItODMyYy03YTg2ZjY2ZWFiMWQiLCJpYXQiOjE3MDIyNTYzNjIsImV4cCI6MTcwMjM0Mjc2MiwianRpIjoiYzRhOWFjZGMtYTYzZi00ZTg1LTgxNjktNjQxMDhiYjdhNGQxIn0.1J7DQBpw5VpDDnOrX8hax8iV2dRRbl4wXG-UUE9s0nw"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}"
  jwt_signing_secret_a = "s~D6T9~M~HjqB"
  jwt_signing_secret_b = "+5wIZ+a&GkWlAidAnS"
  jwt_signing_secret_c = "LnQGw2"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
  timeout_ms15 = 5000
  timeout_ms16 = 5000
  timeout_ms17 = 5000
  retry_limit18 = 3
  retry_limit19 = 3
  region20 = "eu-west-1"
  timeout_ms21 = 5000
  metrics_enabled22 = false
  timeout_ms23 = 5000

  raw_1 = "AKIAPRWC7OXWBFMCRXR3"
  raw_2 = "sM57+0yf6ldWN0yasFj88nrNdE7TVSSiDOo7Hte5"
  metrics_enabled24 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled27 = false
  region28 = "eu-west-1"
  metrics_enabled29 = false
  retry_limit30 = 3
  timeout_ms31 = 5000
  retry_limit32 = 3
  retry_limit33 = 3

  claude_api_key = "${var.DEV_ANTHROPIC_API_KEY_DEFAULT}"
  retry_limit34 = 3
  metrics_enabled35 = false
  timeout_ms36 = 5000
  retry_limit37 = 3
  metrics_enabled38 = false
  metrics_enabled39 = false
  metrics_enabled40 = false
  retry_limit41 = 3

  api_key = "7MbypwTa3x1VyALrRbSPOjDhcl22L5nan7_gmA6MxsM"
  # defaults for local runs
  retry_limit43 = 3
  timeout_ms44 = 5000
  region45 = "eu-west-1"
  metrics_enabled46 = false
  region47 = "eu-west-1"
  # defaults for local runs
  region49 = "eu-west-1"
  metrics_enabled50 = false
  # defaults for local runs

  metrics_enabled52 = false
  retry_limit53 = 3
  retry_limit54 = 3
  region55 = "eu-west-1"
  timeout_ms56 = 5000
  region57 = "eu-west-1"
  retry_limit58 = 3
  retry_limit59 = 3

  ci_field_a = "sk-ant-api03-ECRfCvY_HlyfQ2Y1IV06wPP63M1D3qPX8aAU2tduscHAtM0kuoIW74zsILeaS5kkdN_RP57-hM1wqyXH4EB"
  ci_field_b = "WTmST2ofgkAA"
  ci_field = "${local.ci_field_a}${local.ci_field_b}"
  metrics_enabled60 = false
  region61 = "eu-west-1"
  timeout_ms62 = 5000
  region63 = "eu-west-1"
  metrics_enabled64 = false
  region65 = "eu-west-1"
  timeout_ms66 = 5000
  region67 = "eu-west-1"
  timeout_ms68 = 5000

  val_b64 = "Z2hvX3ZVbm5TS3J2OTFqa0dZbHVoNWFyRGl1bmtuUnBlYzMzbzVreQ=="
  region69 = "eu-west-1"
  region70 = "eu-west-1"
  # defaults for local runs
}