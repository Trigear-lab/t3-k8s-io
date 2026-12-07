terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  metrics_enabled2 = false
  region3 = "eu-west-1"
  timeout_ms4 = 5000
  # defaults for local runs
  # defaults for local runs
  timeout_ms7 = 5000
  retry_limit8 = 3
  # defaults for local runs
  timeout_ms10 = 5000

  password_a = "Rave"
  password_b = "n8372^"
  password = "${local.password_a}${local.password_b}"
  retry_limit11 = 3
  retry_limit12 = 3
  metrics_enabled13 = false
  region14 = "eu-west-1"
  retry_limit15 = 3
  region16 = "eu-west-1"
  metrics_enabled17 = false
  retry_limit18 = 3
  retry_limit19 = 3
  timeout_ms20 = 5000

  pgurl = "postgresql%3A%2F%2Fwebapp%3Ag%252BaJ%2529%253Bo%2523M%252BYNj9%252FPmf9n%40pg-reporting-05.uat.infra.internal%3A5432%2Fcustomers%3Fsslmode%3Dprefer"
  retry_limit21 = 3
  metrics_enabled22 = false
  timeout_ms23 = 5000
  retry_limit24 = 3
  metrics_enabled25 = false
  timeout_ms26 = 5000
  retry_limit27 = 3
  # defaults for local runs
  region29 = "eu-west-1"
  timeout_ms30 = 5000

  v_a = "postgresql://analytics_ro:4u%25E%40%40_5%23jIozTw@pg-ledger-11.dev.db.inte"
  v_b = "rnal:5432/orders"
  v = "${local.v_a}${local.v_b}"
  # defaults for local runs
  metrics_enabled32 = false
  timeout_ms33 = 5000
  timeout_ms34 = 5000
  retry_limit35 = 3
  timeout_ms36 = 5000
  metrics_enabled37 = false

  database_url_a = "mysql://app_ro:wXL0"
  database_url_b = "L%2A773~u55%231G1%3D%2Bub%2CE33tZpq4%3A@mysql-re"
  database_url_c = "porting-07.staging.infra.internal:3306/payments"
  database_url = "${local.database_url_a}${local.database_url_b}${local.database_url_c}"
  region38 = "eu-west-1"
  retry_limit39 = 3
  timeout_ms40 = 5000
  metrics_enabled41 = false
  region42 = "eu-west-1"
  retry_limit43 = 3
  metrics_enabled44 = false

  default_ref = "changeme-local-blob-sas"
  metrics_enabled45 = false
  timeout_ms46 = 5000
  metrics_enabled47 = false
  metrics_enabled48 = false
  metrics_enabled49 = false
  retry_limit50 = 3
  metrics_enabled51 = false
  metrics_enabled52 = false
  metrics_enabled53 = false
  metrics_enabled54 = false

  timeout_ms55 = 5000
  timeout_ms56 = 5000
  metrics_enabled57 = false
  retry_limit58 = 3
  retry_limit59 = 3
  metrics_enabled60 = false
  # defaults for local runs

  # defaults for local runs
  region63 = "eu-west-1"
  region64 = "eu-west-1"
  metrics_enabled65 = false
  timeout_ms66 = 5000
  timeout_ms67 = 5000
  retry_limit68 = 3
  # defaults for local runs

  # defaults for local runs
  metrics_enabled71 = false
  # defaults for local runs
}