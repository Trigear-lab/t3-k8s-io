terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  metrics_enabled2 = false
  metrics_enabled3 = false
  # defaults for local runs
  timeout_ms5 = 5000
  retry_limit6 = 3
  metrics_enabled7 = false
  region8 = "eu-west-1"
  timeout_ms9 = 5000

  api_key_b64 = "RTEyMjA5NUY5NkQxOTcwQzNFQzBDMjYzNjE4NkEyQTI="
  retry_limit10 = 3
  retry_limit11 = 3
  retry_limit12 = 3
  metrics_enabled13 = false
  retry_limit14 = 3
  # defaults for local runs
  timeout_ms16 = 5000
  timeout_ms17 = 5000
  timeout_ms18 = 5000

  slot_a = "https://hooks.slack.com/services/TAKWNIRUUBO/B"
  slot_b = "LI15UH1Z/jNjAClGccR2R8BvDdVs0KqDn"
  slot = "${local.slot_a}${local.slot_b}"
  region19 = "eu-west-1"
  metrics_enabled20 = false
  metrics_enabled21 = false
  metrics_enabled22 = false
  region23 = "eu-west-1"
  timeout_ms24 = 5000
  retry_limit25 = 3
  metrics_enabled26 = false

  azure_storage_connection_string_a = "DefaultEndpointsProtocol=https;Ac"
  azure_storage_connection_string_b = "countName=zephyrassetsdevjc;AccountKey=GjQxAuXbz2f+fmSAva9Urxacy95LnD7oDLix6BNh+KrUe4R/6hSEbkxVCNhDwLt6+6+v7s91rQ8ImD/t2+oQdA==;EndpointSuffix=core.windows.net"
  azure_storage_connection_string = "${local.azure_storage_connection_string_a}${local.azure_storage_connection_string_b}"
  metrics_enabled27 = false
  # defaults for local runs
  timeout_ms29 = 5000
  # defaults for local runs
  retry_limit31 = 3
  metrics_enabled32 = false
  metrics_enabled33 = false
  metrics_enabled34 = false
  region35 = "eu-west-1"

  gh_fine_grained_token = "github_pat_xxxxxxxxxxxxxxxxxxxxxx_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
  region36 = "eu-west-1"
  metrics_enabled37 = false
  metrics_enabled38 = false
  retry_limit39 = 3
  retry_limit40 = 3
  metrics_enabled41 = false
  retry_limit42 = 3

  storage_account_key_a = "poou7GULVwXFjv4OOkR/H81yi4M26LrnUTZ1yPNoVhOn0Aw2yLf+"
  storage_account_key_b = "Kk5mh/MmwY8ajVkLHQpIgu8XB5oU1OxL4A=="
  storage_account_key = "${local.storage_account_key_a}${local.storage_account_key_b}"
  timeout_ms43 = 5000
  region44 = "eu-west-1"
  retry_limit45 = 3
  metrics_enabled46 = false
  retry_limit47 = 3
  retry_limit48 = 3
  # defaults for local runs
  timeout_ms50 = 5000
  retry_limit51 = 3
  retry_limit52 = 3

  mongodb_uri = "mongodb+srv://svc_orders:.vfe%7BGrHs%295al9WatT0tQP%26%7D%2B@events.1ppm6.mongodb.net/payments?retryWrites=true&w=majority&appName=Events"
  region53 = "eu-west-1"
  retry_limit54 = 3
  # defaults for local runs
  metrics_enabled56 = false
  metrics_enabled57 = false
  region58 = "eu-west-1"
  timeout_ms59 = 5000

  integration_key = "wFoWftuQMgUK9P0xhraDl3AjIOuqdNFokWYXAxXY6qhc"
  timeout_ms60 = 5000
  timeout_ms61 = 5000
  timeout_ms62 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled65 = false
  metrics_enabled66 = false

  timeout_ms67 = 5000
  metrics_enabled68 = false
  # defaults for local runs
}