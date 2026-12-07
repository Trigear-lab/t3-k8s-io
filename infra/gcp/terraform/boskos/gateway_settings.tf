terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  retry_limit2 = 3
  retry_limit3 = 3
  region4 = "eu-west-1"
  region5 = "eu-west-1"
  metrics_enabled6 = false
  # defaults for local runs
  retry_limit8 = 3
  region9 = "eu-west-1"
  timeout_ms10 = 5000

  db_password = "VH5Os_Fr?elL^N@?FEp&"
  # defaults for local runs
  # defaults for local runs
  timeout_ms13 = 5000
  region14 = "eu-west-1"
  region15 = "eu-west-1"
  retry_limit16 = 3
  timeout_ms17 = 5000
  # defaults for local runs

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmNvcmUuaW50ZXJuYWwvb2F1dGgyIiwic3ViIjoidXNyX09ZaVpNNHA4djZCeGhKUUciLCJpYXQiOjE3ODcxMjU5Nz"
  jwt_token_b = "csImV4cCI6MTc4NzE"
  jwt_token_c = "yNjI3N30.kv84wfzZBIofGPGhUHFQQ1amtHqcvKWJ8-fUR-l3pqY"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}${local.jwt_token_c}"
  jwt_signing_secret_a = "3M2ubTrCeAZbZ3iPq4cMdO4rT7QmqsZrof2vsJy0ZZI9yiDjtxxCAINnU"
  jwt_signing_secret_b = "HrNq"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}"
  timeout_ms19 = 5000
  region20 = "eu-west-1"
  region21 = "eu-west-1"
  retry_limit22 = 3
  timeout_ms23 = 5000
  retry_limit24 = 3
  retry_limit25 = 3
  # defaults for local runs
  retry_limit27 = 3

  metrics_enabled28 = false
  metrics_enabled29 = false
  timeout_ms30 = 5000
  # defaults for local runs
  region32 = "eu-west-1"
  retry_limit33 = 3
  region34 = "eu-west-1"

  # defaults for local runs
  region36 = "eu-west-1"
  metrics_enabled37 = false
  retry_limit38 = 3
  retry_limit39 = 3
  timeout_ms40 = 5000
  # defaults for local runs
  region42 = "eu-west-1"
  # defaults for local runs

  timeout_ms44 = 5000
  timeout_ms45 = 5000
  retry_limit46 = 3
  region47 = "eu-west-1"
  region48 = "eu-west-1"
  region49 = "eu-west-1"
  # defaults for local runs

  timeout_ms51 = 5000
  retry_limit52 = 3
  timeout_ms53 = 5000
  # defaults for local runs
  region55 = "eu-west-1"
  timeout_ms56 = 5000
  metrics_enabled57 = false
  # defaults for local runs
  retry_limit59 = 3
  # defaults for local runs

  retry_limit61 = 3
  # defaults for local runs
  timeout_ms63 = 5000
  retry_limit64 = 3
  # defaults for local runs
  retry_limit66 = 3
  region67 = "eu-west-1"
  region68 = "eu-west-1"
  # defaults for local runs

  region70 = "eu-west-1"
  retry_limit71 = 3
  timeout_ms72 = 5000
}