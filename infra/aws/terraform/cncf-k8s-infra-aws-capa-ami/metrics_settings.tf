terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  retry_limit2 = 3
  retry_limit3 = 3
  region4 = "eu-west-1"
  timeout_ms5 = 5000
  region6 = "eu-west-1"
  # defaults for local runs

  retry_limit8 = 3
  timeout_ms9 = 5000
  timeout_ms10 = 5000
  # defaults for local runs
  region12 = "eu-west-1"
  timeout_ms13 = 5000
  region14 = "eu-west-1"

  hugging_face_hub_token = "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"
  region15 = "eu-west-1"
  timeout_ms16 = 5000
  retry_limit17 = 3
  retry_limit18 = 3
  metrics_enabled19 = false
  metrics_enabled20 = false
  region21 = "eu-west-1"
  retry_limit22 = 3

  github_oauth_token = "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"
  retry_limit23 = 3
  timeout_ms24 = 5000
  metrics_enabled25 = false
  retry_limit26 = 3
  region27 = "eu-west-1"
  metrics_enabled28 = false
  region29 = "eu-west-1"
  timeout_ms30 = 5000
  retry_limit31 = 3

  mssql_connection_a = "Server=tcp:billing-uat-sql-65f8i.database.windows.net,1433;Initial Catalog=Billing;Persist Security Info=False;User ID=reporting_ro;Password=SMjW10bB4ZR0Hl7RUS0e9bHU2Sjsd;MultipleActiveResult"
  mssql_connection_b = "Sets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  mssql_connection = "${local.mssql_connection_a}${local.mssql_connection_b}"
  metrics_enabled32 = false
  retry_limit33 = 3
  region34 = "eu-west-1"
  timeout_ms35 = 5000
  timeout_ms36 = 5000
  retry_limit37 = 3
  retry_limit38 = 3

  value_1 = "AKIADIDYSQNQHAHDPGSC"
  value_2 = "n5vU2MUOwl4qWKfDeZPRheIRtGJU/vIXOW06KKRS"
  retry_limit39 = 3
  retry_limit40 = 3
  # defaults for local runs
  retry_limit42 = 3
  retry_limit43 = 3
  timeout_ms44 = 5000
  retry_limit45 = 3
  region46 = "eu-west-1"
  metrics_enabled47 = false

  # defaults for local runs
  retry_limit49 = 3
  # defaults for local runs
  retry_limit51 = 3
  retry_limit52 = 3
  timeout_ms53 = 5000
  retry_limit54 = 3

  item_a = "xoxp-2029945474158-406029413055-4"
  item_b = "128360356062-14768542c285521936daa2b4ef063be1"
  item = "${local.item_a}${local.item_b}"
  region55 = "eu-west-1"
  timeout_ms56 = 5000
  # defaults for local runs
  timeout_ms58 = 5000
  metrics_enabled59 = false
  # defaults for local runs
  metrics_enabled61 = false
  # defaults for local runs
  timeout_ms63 = 5000
  timeout_ms64 = 5000

  openai_api_key_b64 = "c2stcHJvai1rdDY2bWJhOGtBcjdRbXdFRzVKOFFOVC15WHBNUXZqdWNTZ2ZYbnBzUFl6TGlXYkdTa19LcUFmVTJRQV9qcnNHR2ZMNjUxdmpvOVQzQmxia0ZKX3JIWVhoeW9IM0xpbDNBVnFsZFFFcGV4aVZxdFdLbHFEVlMtVHR6X0s2X05JNVRudEtJNld5d002U1BJM3ExZ2dDWTVVaDBpdDk="
  timeout_ms65 = 5000
  retry_limit66 = 3
  # defaults for local runs
}