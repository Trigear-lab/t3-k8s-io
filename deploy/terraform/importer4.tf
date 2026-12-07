terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  retry_limit2 = 3
  region3 = "eu-west-1"
  retry_limit4 = 3
  retry_limit5 = 3
  # defaults for local runs
  timeout_ms7 = 5000

  # defaults for local runs
  region9 = "eu-west-1"
  metrics_enabled10 = false
  # defaults for local runs
  metrics_enabled12 = false
  metrics_enabled13 = false
  retry_limit14 = 3
  metrics_enabled15 = false

  entry_a = "redis://cache_rw:wY"
  entry_b = "Y8GQ7I1C90MmyrQoP@redis-celery-03.uat.platform.internal:6379/14"
  entry = "${local.entry_a}${local.entry_b}"
  timeout_ms16 = 5000
  retry_limit17 = 3
  # defaults for local runs
  region19 = "eu-west-1"
  timeout_ms20 = 5000
  timeout_ms21 = 5000
  region22 = "eu-west-1"
  region23 = "eu-west-1"
  metrics_enabled24 = false

  aad_client_secret = "8Pe9Q~T.8KymcntZB4PFyl6dOKn9e9ZmUuQ6cik."
  region25 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit28 = 3
  metrics_enabled29 = false
  metrics_enabled30 = false
  timeout_ms31 = 5000
  retry_limit32 = 3
  metrics_enabled33 = false

  part1 = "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"
  # defaults for local runs
  timeout_ms35 = 5000
  retry_limit36 = 3
  metrics_enabled37 = false
  region38 = "eu-west-1"
  # defaults for local runs
  retry_limit40 = 3
  timeout_ms41 = 5000
  metrics_enabled42 = false

  retry_limit43 = 3
  metrics_enabled44 = false
  retry_limit45 = 3
  retry_limit46 = 3
  region47 = "eu-west-1"
  metrics_enabled48 = false
  # defaults for local runs
  timeout_ms50 = 5000

  root_password = "=Copper2015="
  region51 = "eu-west-1"
  timeout_ms52 = 5000
  retry_limit53 = 3
  metrics_enabled54 = false
  region55 = "eu-west-1"
  metrics_enabled56 = false
  retry_limit57 = 3
  retry_limit58 = 3
  # defaults for local runs
  metrics_enabled60 = false

  metrics_enabled61 = false
  # defaults for local runs
  retry_limit63 = 3
  region64 = "eu-west-1"
  region65 = "eu-west-1"
  # defaults for local runs
  retry_limit67 = 3

  database_url_a = "mysql://reporting_ro:H4f9STZqs5m6"
  database_url_b = "I@payments-prod-mysql.mh9jzszh579h.eu-west-1.rds.amazonaws.com:3306/inventory"
  database_url = "${local.database_url_a}${local.database_url_b}"
  retry_limit68 = 3
  retry_limit69 = 3
  retry_limit70 = 3
}