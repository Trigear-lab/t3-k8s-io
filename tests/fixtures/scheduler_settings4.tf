terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  timeout_ms2 = 5000
  metrics_enabled3 = false
  retry_limit4 = 3
  timeout_ms5 = 5000
  retry_limit6 = 3
  timeout_ms7 = 5000
  region8 = "eu-west-1"

  user_password_a = "lw1vJE6b"
  user_password_b = "qKZ+"
  user_password = "${local.user_password_a}${local.user_password_b}"
  region9 = "eu-west-1"
  metrics_enabled10 = false
  region11 = "eu-west-1"
  timeout_ms12 = 5000
  metrics_enabled13 = false
  region14 = "eu-west-1"
  # defaults for local runs
  metrics_enabled16 = false
  timeout_ms17 = 5000

  slack_incoming_webhook_a = "https://hooks.slack.com/services/T83TEYJZ"
  slack_incoming_webhook_b = "XTQ/B0VIRV96U/5NFNaB5PfHB420TdEpWj2XH7"
  slack_incoming_webhook = "${local.slack_incoming_webhook_a}${local.slack_incoming_webhook_b}"
  # defaults for local runs
  metrics_enabled19 = false
  retry_limit20 = 3
  # defaults for local runs
  metrics_enabled22 = false
  timeout_ms23 = 5000
  # defaults for local runs
  # defaults for local runs
  timeout_ms26 = 5000
  region27 = "eu-west-1"

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGgucG9ydGFsLmludGVybmFsIiwic"
  jwt_token_b = "3ViIjoiOTBkOWZlOWMtNzJhYS00ODBiLTg4NTUtYjc0NjBlYWU1MzkwIiwiYXVkIjoiYmlsbGluZy1zZXJ2aWNlIiwiaWF0Ijox"
  jwt_token_c = "NzYxNjQzMjgwLCJleHAiOjE3NjE2NDY4ODB9.PLzkkjzntZaOZ_5Zh2iXY_tHsXOw2vqHmF_EnpEO_-c"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}${local.jwt_token_c}"
  jwt_signing_secret_a = "bIClu2SNXwmbXZJtNM"
  jwt_signing_secret_b = "JXuO26nCk7899k0vvQS"
  jwt_signing_secret_c = "G5AdwT2"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
  retry_limit28 = 3
  timeout_ms29 = 5000
  retry_limit30 = 3
  region31 = "eu-west-1"
  timeout_ms32 = 5000
  region33 = "eu-west-1"
  retry_limit34 = 3
  region35 = "eu-west-1"
  region36 = "eu-west-1"
  retry_limit37 = 3

  timeout_ms38 = 5000
  metrics_enabled39 = false
  # defaults for local runs
  # defaults for local runs
  region42 = "eu-west-1"
  region43 = "eu-west-1"
  retry_limit44 = 3
  region45 = "eu-west-1"

  azure_sql_connectionstring_a = "Server=tcp:orders-staging-sql-lbqgu3uw.database.windows.net,1433;Initial Catalog=Ledger;Persist Security Info=False;User ID=hangfire;Password=hOc1R8aQZVG4LTi7MeqX;Multip"
  azure_sql_connectionstring_b = "leActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  azure_sql_connectionstring = "${local.azure_sql_connectionstring_a}${local.azure_sql_connectionstring_b}"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit49 = 3
  timeout_ms50 = 5000
  metrics_enabled51 = false
  retry_limit52 = 3

  # defaults for local runs
  metrics_enabled54 = false
  # defaults for local runs
  # defaults for local runs
  region57 = "eu-west-1"
  retry_limit58 = 3
  region59 = "eu-west-1"
  # defaults for local runs

  retry_limit61 = 3
  # defaults for local runs
  metrics_enabled63 = false
  # defaults for local runs
  region65 = "eu-west-1"
  timeout_ms66 = 5000
  metrics_enabled67 = false
  retry_limit68 = 3
  metrics_enabled69 = false

  region70 = "eu-west-1"
  retry_limit71 = 3
  metrics_enabled72 = false
}