terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  metrics_enabled2 = false
  retry_limit3 = 3
  region4 = "eu-west-1"
  # defaults for local runs
  timeout_ms6 = 5000
  metrics_enabled7 = false

  content_a = "sv=2023-08-03&ss=bfqt&srt=o&sp=r&se=2026-1"
  content_b = "1-01T20:34:35Z&st=2024-11-01T20:34:35Z&spr=https,http&sig=ETZeSRdr5t2EWVkqNwRoFjCWCs1995oJAy%2BciVlbgbo%3D"
  content = "${local.content_a}${local.content_b}"
  timeout_ms8 = 5000
  metrics_enabled9 = false
  metrics_enabled10 = false
  # defaults for local runs
  region12 = "eu-west-1"
  timeout_ms13 = 5000
  retry_limit14 = 3
  metrics_enabled15 = false

  azure_storage_account_key = "mLqPZ6X0Aj3d4qYBVcZi5bRtG6ZNifo7+f74tZENw2tGSk4Tg3XhRowH+4S9UcutqFpOy780NP7dTEoEM9mKYQ=="
  # defaults for local runs
  metrics_enabled17 = false
  metrics_enabled18 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled21 = false
  region22 = "eu-west-1"
  metrics_enabled23 = false
  # defaults for local runs
  retry_limit25 = 3

  raw_1_a = "AKIAIBAZG"
  raw_1_b = "NFAUHOIXMGL"
  raw_1 = "${local.raw_1_a}${local.raw_1_b}"
  raw_2_a = "Z4x4zytOflIppSG+pLIyqHA"
  raw_2_b = "MDMQ"
  raw_2_c = "gh6wx3k3j0h9M"
  raw_2 = "${local.raw_2_a}${local.raw_2_b}${local.raw_2_c}"
  # defaults for local runs
  timeout_ms27 = 5000
  metrics_enabled28 = false
  timeout_ms29 = 5000
  retry_limit30 = 3
  timeout_ms31 = 5000
  retry_limit32 = 3
  metrics_enabled33 = false

  slack_webhook_url_a = "https://hooks.slack.com/services/TAEEFHO0"
  slack_webhook_url_b = "X36/B0HM95617T3/UeYcjHwP49VXxkI4K7W5JVHu"
  slack_webhook_url = "${local.slack_webhook_url_a}${local.slack_webhook_url_b}"
  region34 = "eu-west-1"
  metrics_enabled35 = false
  retry_limit36 = 3
  region37 = "eu-west-1"
  timeout_ms38 = 5000
  metrics_enabled39 = false
  region40 = "eu-west-1"
  metrics_enabled41 = false
  metrics_enabled42 = false
  # defaults for local runs

  region44 = "eu-west-1"
  metrics_enabled45 = false
  region46 = "eu-west-1"
  retry_limit47 = 3
  region48 = "eu-west-1"
  retry_limit49 = 3
  metrics_enabled50 = false
  region51 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs

  region54 = "eu-west-1"
  timeout_ms55 = 5000
  metrics_enabled56 = false
  region57 = "eu-west-1"
  timeout_ms58 = 5000
  # defaults for local runs
  retry_limit60 = 3

  timeout_ms61 = 5000
  region62 = "eu-west-1"
  metrics_enabled63 = false
  region64 = "eu-west-1"
  # defaults for local runs
  timeout_ms66 = 5000
  # defaults for local runs
  retry_limit68 = 3

  retry_limit69 = 3
  metrics_enabled70 = false
  retry_limit71 = 3
}