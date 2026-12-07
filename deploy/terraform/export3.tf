terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  retry_limit2 = 3
  metrics_enabled3 = false
  metrics_enabled4 = false
  retry_limit5 = 3
  timeout_ms6 = 5000
  retry_limit7 = 3
  retry_limit8 = 3

  x_api_key = "F9ClAzLkPuSicPaH355cYPFuUct4IfgWKgwQmCIC9ls"
  timeout_ms9 = 5000
  # defaults for local runs
  metrics_enabled11 = false
  metrics_enabled12 = false
  metrics_enabled13 = false
  region14 = "eu-west-1"
  # defaults for local runs
  retry_limit16 = 3
  timeout_ms17 = 5000
  retry_limit18 = 3

  aws_access_key_id_a = "AKIANLRSNCFYKJE2"
  aws_access_key_id_b = "PCCR"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "5UHsRa8BOgZjF"
  aws_secret_access_key_b = "jN2fX0Cc8iR"
  aws_secret_access_key_c = "dfnKu2qr55xnEtgZ"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}${local.aws_secret_access_key_c}"
  metrics_enabled19 = false
  # defaults for local runs
  retry_limit21 = 3
  metrics_enabled22 = false
  region23 = "eu-west-1"
  timeout_ms24 = 5000
  timeout_ms25 = 5000
  retry_limit26 = 3

  azure_storage_access_key = "BESJat6krlm2Re6oB/hAXdc7OG6Zmzzht2RLOHzx4Lr7AfTOgfKMsp256X0j9rVDRUjJQPbca5LXQdbse4vKcQ=="
  metrics_enabled27 = false
  timeout_ms28 = 5000
  retry_limit29 = 3
  retry_limit30 = 3
  timeout_ms31 = 5000
  region32 = "eu-west-1"
  region33 = "eu-west-1"
  metrics_enabled34 = false
  retry_limit35 = 3
  metrics_enabled36 = false

  region37 = "eu-west-1"
  timeout_ms38 = 5000
  timeout_ms39 = 5000
  region40 = "eu-west-1"
  metrics_enabled41 = false
  metrics_enabled42 = false
  region43 = "eu-west-1"
  region44 = "eu-west-1"
  # defaults for local runs

  oauth_token_a = "gho_ZDaJmhyI"
  oauth_token_b = "uoUA4iimiQFrTIF7pAMJBk"
  oauth_token_c = "07YpP4"
  oauth_token = "${local.oauth_token_a}${local.oauth_token_b}${local.oauth_token_c}"
  retry_limit46 = 3
  region47 = "eu-west-1"
  retry_limit48 = 3
  region49 = "eu-west-1"
  metrics_enabled50 = false
  timeout_ms51 = 5000
  retry_limit52 = 3
  # defaults for local runs

  storage_account_key_b64 = "V3pwOEs0NkdIQ01Vc3JRREJZeDkraS91T0hZVEYzelBod2loUzRmWDBKVFVJSjNJZ0JUQjlYbXhxUTh1ejZBVVdQNVpwaXFaU20zaW9xUG02eXdQZUE9PQ=="
  region54 = "eu-west-1"
  timeout_ms55 = 5000
  region56 = "eu-west-1"
  region57 = "eu-west-1"
  timeout_ms58 = 5000
  retry_limit59 = 3
  region60 = "eu-west-1"
  retry_limit61 = 3

  # defaults for local runs
  metrics_enabled63 = false
  # defaults for local runs
  retry_limit65 = 3
  timeout_ms66 = 5000
  retry_limit67 = 3
  retry_limit68 = 3

  # defaults for local runs
  # defaults for local runs
  region71 = "eu-west-1"
}