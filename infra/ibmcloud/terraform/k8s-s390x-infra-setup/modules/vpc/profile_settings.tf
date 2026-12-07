terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  retry_limit2 = 3
  region3 = "eu-west-1"
  timeout_ms4 = 5000
  retry_limit5 = 3
  retry_limit6 = 3
  region7 = "eu-west-1"
  region8 = "eu-west-1"
  timeout_ms9 = 5000

  extra_a = "DefaultEndpoint"
  extra_b = "sProtocol=https;AccountName=salumenfuncdev5924;AccountKey=Nysorg8220Lj+MGjEWTYynYcAsq5V/BnGWxyUTllP4eb4G3Bx2Sh+W"
  extra_c = "BkDYMJ/a33VZhey/tnfmZIkMBqIMtYKQ==;EndpointSuffix=core.windows.net"
  extra = "${local.extra_a}${local.extra_b}${local.extra_c}"
  # defaults for local runs
  retry_limit11 = 3
  # defaults for local runs
  region13 = "eu-west-1"
  region14 = "eu-west-1"
  metrics_enabled15 = false
  # defaults for local runs
  region17 = "eu-west-1"
  # defaults for local runs

  # defaults for local runs
  timeout_ms20 = 5000
  timeout_ms21 = 5000
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  metrics_enabled24 = false
  # defaults for local runs

  timeout_ms26 = 5000
  # defaults for local runs
  retry_limit28 = 3
  # defaults for local runs
  retry_limit30 = 3
  timeout_ms31 = 5000
  retry_limit32 = 3
  metrics_enabled33 = false
  metrics_enabled34 = false

  retry_limit35 = 3
  region36 = "eu-west-1"
  region37 = "eu-west-1"
  # defaults for local runs
  region39 = "eu-west-1"
  retry_limit40 = 3
  # defaults for local runs
  metrics_enabled42 = false

  # defaults for local runs
  region44 = "eu-west-1"
  region45 = "eu-west-1"
  region46 = "eu-west-1"
  region47 = "eu-west-1"
  timeout_ms48 = 5000
  retry_limit49 = 3
  # defaults for local runs

  region51 = "eu-west-1"
  retry_limit52 = 3
  timeout_ms53 = 5000
  retry_limit54 = 3
  timeout_ms55 = 5000
  region56 = "eu-west-1"
  region57 = "eu-west-1"
  metrics_enabled58 = false
  region59 = "eu-west-1"

  retry_limit60 = 3
  region61 = "eu-west-1"
  region62 = "eu-west-1"
  region63 = "eu-west-1"
  timeout_ms64 = 5000
  # defaults for local runs
  timeout_ms66 = 5000
  retry_limit67 = 3
  timeout_ms68 = 5000

  region69 = "eu-west-1"
  region70 = "eu-west-1"
  region71 = "eu-west-1"
}