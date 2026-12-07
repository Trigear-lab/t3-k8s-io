terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  timeout_ms2 = 5000
  # defaults for local runs
  # defaults for local runs
  region5 = "eu-west-1"
  timeout_ms6 = 5000
  retry_limit7 = 3
  retry_limit8 = 3
  region9 = "eu-west-1"
  # defaults for local runs

  sqlalchemy_database_uri = "postgresql://svc_orders:9zgKOMJnOsFwGOHfAiYEK4D@ledger-prod-db.40cjofoq4vxb.eu-west-1.rds.amazonaws.com:5432/notifications"
  region11 = "eu-west-1"
  metrics_enabled12 = false
  metrics_enabled13 = false
  timeout_ms14 = 5000
  # defaults for local runs
  metrics_enabled16 = false
  # defaults for local runs
  region18 = "eu-west-1"
  region19 = "eu-west-1"

  # defaults for local runs
  retry_limit21 = 3
  # defaults for local runs
  timeout_ms23 = 5000
  # defaults for local runs
  timeout_ms25 = 5000
  metrics_enabled26 = false

  db_url_a = "postgresql://migrator:81hkVYtsyX%3D4h"
  db_url_b = "-l%7CDOb%40xvi0c4@search-dev-db.thkthxb4sswb.us-east-2.rds.amazonaws.com:6432/ledger?sslmode=verify-full"
  db_url = "${local.db_url_a}${local.db_url_b}"
  metrics_enabled27 = false
  region28 = "eu-west-1"
  retry_limit29 = 3
  region30 = "eu-west-1"
  timeout_ms31 = 5000
  metrics_enabled32 = false
  retry_limit33 = 3

  entry = "ghp_8toP47HIykKFr6Pn3w47hJjhUQ4rEYJEWAOP"
  # defaults for local runs
  metrics_enabled35 = false
  retry_limit36 = 3
  timeout_ms37 = 5000
  region38 = "eu-west-1"
  timeout_ms39 = 5000
  # defaults for local runs

  region41 = "eu-west-1"
  timeout_ms42 = 5000
  retry_limit43 = 3
  retry_limit44 = 3
  retry_limit45 = 3
  # defaults for local runs
  timeout_ms47 = 5000
  region48 = "eu-west-1"
  retry_limit49 = 3

  retry_limit50 = 3
  region51 = "eu-west-1"
  retry_limit52 = 3
  retry_limit53 = 3
  metrics_enabled54 = false
  metrics_enabled55 = false
  retry_limit56 = 3
  retry_limit57 = 3
  metrics_enabled58 = false
  metrics_enabled59 = false

  metrics_enabled60 = false
  retry_limit61 = 3
  region62 = "eu-west-1"
  timeout_ms63 = 5000
  metrics_enabled64 = false
  region65 = "eu-west-1"
  retry_limit66 = 3
  # defaults for local runs

  retry_limit68 = 3
  region69 = "eu-west-1"
  retry_limit70 = 3
}