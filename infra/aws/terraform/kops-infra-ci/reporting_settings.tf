terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  region2 = "eu-west-1"
  region3 = "eu-west-1"
  timeout_ms4 = 5000
  metrics_enabled5 = false
  # defaults for local runs
  timeout_ms7 = 5000
  region8 = "eu-west-1"

  payload_a = "ghs_C1drgRpOow3o"
  payload_b = "bC1Br8AaUt"
  payload_c = "t8iJ9cuv3t2A0v"
  payload = "${local.payload_a}${local.payload_b}${local.payload_c}"
  timeout_ms9 = 5000
  # defaults for local runs
  retry_limit11 = 3
  # defaults for local runs
  timeout_ms13 = 5000
  retry_limit14 = 3
  retry_limit15 = 3
  # defaults for local runs
  retry_limit17 = 3
  # defaults for local runs

  timeout_ms19 = 5000
  timeout_ms20 = 5000
  timeout_ms21 = 5000
  retry_limit22 = 3
  retry_limit23 = 3
  metrics_enabled24 = false
  region25 = "eu-west-1"

  # defaults for local runs
  metrics_enabled27 = false
  region28 = "eu-west-1"
  region29 = "eu-west-1"
  # defaults for local runs
  region31 = "eu-west-1"
  # defaults for local runs

  metrics_enabled33 = false
  region34 = "eu-west-1"
  metrics_enabled35 = false
  region36 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms39 = 5000
  timeout_ms40 = 5000

  metrics_enabled41 = false
  # defaults for local runs
  metrics_enabled43 = false
  retry_limit44 = 3
  timeout_ms45 = 5000
  metrics_enabled46 = false
  metrics_enabled47 = false

  # defaults for local runs
  timeout_ms49 = 5000
  retry_limit50 = 3
  # defaults for local runs
  timeout_ms52 = 5000
  retry_limit53 = 3
  retry_limit54 = 3
  metrics_enabled55 = false
  # defaults for local runs

  # defaults for local runs
  retry_limit58 = 3
  timeout_ms59 = 5000
  region60 = "eu-west-1"
  metrics_enabled61 = false
  region62 = "eu-west-1"
  retry_limit63 = 3

  # defaults for local runs
  region65 = "eu-west-1"
  timeout_ms66 = 5000
}