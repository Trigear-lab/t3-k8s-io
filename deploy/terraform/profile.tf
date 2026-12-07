terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  timeout_ms2 = 5000
  retry_limit3 = 3
  timeout_ms4 = 5000
  # defaults for local runs
  region6 = "eu-west-1"
  region7 = "eu-west-1"
  # defaults for local runs
  timeout_ms9 = 5000
  metrics_enabled10 = false

  db_connection_a = "Data Source=sql-erp-05.qa.platform.internal;Initial Catalog=Analytics;User ID=etl_loader;Password=fP:!/Bmc,4N"
  db_connection_b = "0BKvR2;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30"
  db_connection = "${local.db_connection_a}${local.db_connection_b}"
  retry_limit11 = 3
  timeout_ms12 = 5000
  metrics_enabled13 = false
  retry_limit14 = 3
  timeout_ms15 = 5000
  timeout_ms16 = 5000
  timeout_ms17 = 5000
  retry_limit18 = 3
  timeout_ms19 = 5000
  region20 = "eu-west-1"

  metrics_enabled21 = false
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  # defaults for local runs
  timeout_ms25 = 5000
  # defaults for local runs
  region27 = "eu-west-1"
  # defaults for local runs

  region29 = "eu-west-1"
  retry_limit30 = 3
  metrics_enabled31 = false
  region32 = "eu-west-1"
  # defaults for local runs
  retry_limit34 = 3
  # defaults for local runs

  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled40 = false
  timeout_ms41 = 5000
  # defaults for local runs

  metrics_enabled43 = false
  region44 = "eu-west-1"
  timeout_ms45 = 5000
  # defaults for local runs
  retry_limit47 = 3
  # defaults for local runs
  metrics_enabled49 = false
  timeout_ms50 = 5000
  retry_limit51 = 3

  retry_limit52 = 3
  region53 = "eu-west-1"
  region54 = "eu-west-1"
  timeout_ms55 = 5000
  metrics_enabled56 = false
  # defaults for local runs
  metrics_enabled58 = false
  # defaults for local runs

  timeout_ms60 = 5000
  timeout_ms61 = 5000
  timeout_ms62 = 5000
  timeout_ms63 = 5000
  metrics_enabled64 = false
  # defaults for local runs
  retry_limit66 = 3
  retry_limit67 = 3
  timeout_ms68 = 5000

  # defaults for local runs
  # defaults for local runs
  metrics_enabled71 = false
}