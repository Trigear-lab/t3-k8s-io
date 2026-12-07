terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  metrics_enabled2 = false
  retry_limit3 = 3
  metrics_enabled4 = false
  timeout_ms5 = 5000
  region6 = "eu-west-1"
  # defaults for local runs

  github_pat = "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"
  retry_limit8 = 3
  # defaults for local runs
  timeout_ms10 = 5000
  retry_limit11 = 3
  timeout_ms12 = 5000
  retry_limit13 = 3
  # defaults for local runs

  slack_user_token = "xoxp-492939896705-99203623519-9926938022286-691428f7faa049c233a51e6e446500ed"
  retry_limit15 = 3
  timeout_ms16 = 5000
  metrics_enabled17 = false
  timeout_ms18 = 5000
  retry_limit19 = 3
  region20 = "eu-west-1"
  metrics_enabled21 = false

  timeout_ms22 = 5000
  metrics_enabled23 = false
  region24 = "eu-west-1"
  timeout_ms25 = 5000
  region26 = "eu-west-1"
  retry_limit27 = 3
  timeout_ms28 = 5000
  region29 = "eu-west-1"
  retry_limit30 = 3
  retry_limit31 = 3

  slack_api_token = "xoxb-841823545894-2829767356026-MTTbn4JGdRUQk12RREJiokHN"
  metrics_enabled32 = false
  # defaults for local runs
  region34 = "eu-west-1"
  retry_limit35 = 3
  metrics_enabled36 = false
  metrics_enabled37 = false
  timeout_ms38 = 5000

  timeout_ms39 = 5000
  # defaults for local runs
  timeout_ms41 = 5000
  timeout_ms42 = 5000
  metrics_enabled43 = false
  region44 = "eu-west-1"
  retry_limit45 = 3
  timeout_ms46 = 5000

  aws_access_key_id_a = "AKIAVH"
  aws_access_key_id_b = "JBXQAAVD3Q6ECK"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "LdDHAP+jwAek6Nr"
  aws_secret_access_key_b = "0r77J3TMs"
  aws_secret_access_key_c = "TeUVS+PSP0OwkPwt"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}${local.aws_secret_access_key_c}"
  timeout_ms47 = 5000
  timeout_ms48 = 5000
  region49 = "eu-west-1"
  # defaults for local runs
  timeout_ms51 = 5000
  timeout_ms52 = 5000
  # defaults for local runs
  region54 = "eu-west-1"

  github_access_token_a = "gho_4LZtuNel5hC4lrx"
  github_access_token_b = "o6zS60x2BlQinGr3znDLR"
  github_access_token = "${local.github_access_token_a}${local.github_access_token_b}"
  metrics_enabled55 = false
  metrics_enabled56 = false
  region57 = "eu-west-1"
  retry_limit58 = 3
  timeout_ms59 = 5000
  region60 = "eu-west-1"
  # defaults for local runs
  retry_limit62 = 3

  region63 = "eu-west-1"
  region64 = "eu-west-1"
  timeout_ms65 = 5000
}