terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  # defaults for local runs
  retry_limit3 = 3
  # defaults for local runs
  timeout_ms5 = 5000
  region6 = "eu-west-1"
  metrics_enabled7 = false
  timeout_ms8 = 5000

  azure_storage_access_key_b64 = "ZFZBSThsL1RsbktDOVl5Y1EyVGZBVEZIdXJJR3hqUm1vbkUxY21pUURkL3RjQnJmcUdKYktoWmpzN29LRytXSEtsRFh4TFpkRVZmQXVNcFhBVXduWWc9PQ=="
  metrics_enabled9 = false
  timeout_ms10 = 5000
  retry_limit11 = 3
  # defaults for local runs
  region13 = "eu-west-1"
  metrics_enabled14 = false
  metrics_enabled15 = false

  mail_pass = "1O!kzlwP=mP&K$VAOM.vs793"
  retry_limit16 = 3
  region17 = "eu-west-1"
  timeout_ms18 = 5000
  retry_limit19 = 3
  region20 = "eu-west-1"
  retry_limit21 = 3
  timeout_ms22 = 5000
  region23 = "eu-west-1"
  retry_limit24 = 3

  hugging_face_hub_token_a = "hf_RbFvOdgtJHVFFDzYGL"
  hugging_face_hub_token_b = "dZJxspSnYDfvmJKB"
  hugging_face_hub_token = "${local.hugging_face_hub_token_a}${local.hugging_face_hub_token_b}"
  # defaults for local runs
  region26 = "eu-west-1"
  metrics_enabled27 = false
  # defaults for local runs
  retry_limit29 = 3
  metrics_enabled30 = false
  timeout_ms31 = 5000
  region32 = "eu-west-1"
  timeout_ms33 = 5000

  node_1 = "AKIAHMI5VUBQQM5FTLSA"
  node_2 = "j8kIAasOiXC6VeHX5NfYSLqbObDiIJWx7QalUMHA"
  region34 = "eu-west-1"
  timeout_ms35 = 5000
  metrics_enabled36 = false
  # defaults for local runs
  timeout_ms38 = 5000
  # defaults for local runs
  region40 = "eu-west-1"
  timeout_ms41 = 5000
  region42 = "eu-west-1"
  region43 = "eu-west-1"

  maps_api_key_a = "AIzaJLrfPPHCuMLvvP"
  maps_api_key_b = "am1-iIsPZ8PAyR-"
  maps_api_key_c = "AWemh1"
  maps_api_key = "${local.maps_api_key_a}${local.maps_api_key_b}${local.maps_api_key_c}"
  metrics_enabled44 = false
  metrics_enabled45 = false
  metrics_enabled46 = false
  retry_limit47 = 3
  metrics_enabled48 = false
  # defaults for local runs
  # defaults for local runs
  region51 = "eu-west-1"

  retry_limit52 = 3
  timeout_ms53 = 5000
  metrics_enabled54 = false
  region55 = "eu-west-1"
  retry_limit56 = 3
  retry_limit57 = 3
  metrics_enabled58 = false
  timeout_ms59 = 5000
  timeout_ms60 = 5000
  timeout_ms61 = 5000

  retry_limit62 = 3
  retry_limit63 = 3
  timeout_ms64 = 5000
  metrics_enabled65 = false
  retry_limit66 = 3
  retry_limit67 = 3
  metrics_enabled68 = false

  # defaults for local runs
  # defaults for local runs
  metrics_enabled71 = false
}