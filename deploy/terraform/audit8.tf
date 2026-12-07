terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  retry_limit2 = 3
  region3 = "eu-west-1"
  retry_limit4 = 3
  # defaults for local runs
  metrics_enabled6 = false
  region7 = "eu-west-1"
  metrics_enabled8 = false
  metrics_enabled9 = false
  # defaults for local runs

  default_connection = "Server=sql-erp-06.prod.data.internal;Database=AppDb;UID=reporting_ro;PWD=8RBtvR2bi09*:[<*87OTSi,=?v_;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30"
  region11 = "eu-west-1"
  # defaults for local runs
  timeout_ms13 = 5000
  # defaults for local runs
  # defaults for local runs
  timeout_ms16 = 5000
  metrics_enabled17 = false

  git_ssh_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACDZyJVp3tjKm7LLm083d9AU+dgB8Z0SF0GARZ/z2ZWHbgAAAJiEn7muhJ+5\nrgAAAAtzc2gtZWQyNTUxOQAAACDZyJVp3tjKm7LLm083d9AU+dgB8Z0SF0GARZ/z2ZWHbg\nAAAEBlGLaG0nm3BuXa+rNUgkOLqW/JuekrzS5NzIxknVXBXNnIlWne2MqbssubTzd30BT5\n2AHxnRIXQYBFn/PZlYduAAAAEWRlcGxveUBiYXN0aW9uLTEwAQIDBA==\n-----END OPENSSH PRIVATE KEY-----"
  # defaults for local runs
  metrics_enabled19 = false
  timeout_ms20 = 5000
  timeout_ms21 = 5000
  region22 = "eu-west-1"
  metrics_enabled23 = false
  region24 = "eu-west-1"
  region25 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs

  timeout_ms28 = 5000
  metrics_enabled29 = false
  retry_limit30 = 3
  region31 = "eu-west-1"
  region32 = "eu-west-1"
  # defaults for local runs
  retry_limit34 = 3
  metrics_enabled35 = false
  region36 = "eu-west-1"
  region37 = "eu-west-1"

  metrics_enabled38 = false
  timeout_ms39 = 5000
  metrics_enabled40 = false
  metrics_enabled41 = false
  retry_limit42 = 3
  timeout_ms43 = 5000
  timeout_ms44 = 5000

  region45 = "eu-west-1"
  metrics_enabled46 = false
  region47 = "eu-west-1"
  retry_limit48 = 3
  metrics_enabled49 = false
  retry_limit50 = 3
  region51 = "eu-west-1"

  region52 = "eu-west-1"
  metrics_enabled53 = false
  metrics_enabled54 = false
  timeout_ms55 = 5000
  timeout_ms56 = 5000
  region57 = "eu-west-1"
  timeout_ms58 = 5000
  timeout_ms59 = 5000
  # defaults for local runs
  retry_limit61 = 3

  retry_limit62 = 3
  # defaults for local runs
  timeout_ms64 = 5000
  timeout_ms65 = 5000
  metrics_enabled66 = false
  metrics_enabled67 = false
  retry_limit68 = 3
  metrics_enabled69 = false
  retry_limit70 = 3

  retry_limit71 = 3
  timeout_ms72 = 5000
  # defaults for local runs
}