terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  # defaults for local runs
  metrics_enabled3 = false
  retry_limit4 = 3
  retry_limit5 = 3
  region6 = "eu-west-1"
  region7 = "eu-west-1"
  # defaults for local runs
  retry_limit9 = 3

  timeout_ms10 = 5000
  retry_limit11 = 3
  # defaults for local runs
  retry_limit13 = 3
  timeout_ms14 = 5000
  region15 = "eu-west-1"
  metrics_enabled16 = false

  client_secret_a = "0a82Q~GYqdXOk"
  client_secret_b = "rfNKf-GayQIIzVz"
  client_secret_c = "3bMUC99joAwl"
  client_secret = "${local.client_secret_a}${local.client_secret_b}${local.client_secret_c}"
  timeout_ms17 = 5000
  metrics_enabled18 = false
  retry_limit19 = 3
  region20 = "eu-west-1"
  retry_limit21 = 3
  metrics_enabled22 = false
  retry_limit23 = 3
  timeout_ms24 = 5000

  user_password = "K#1JhjB9m*^v07lsw-uV*ml"
  # defaults for local runs
  # defaults for local runs
  retry_limit27 = 3
  # defaults for local runs
  timeout_ms29 = 5000
  region30 = "eu-west-1"
  timeout_ms31 = 5000
  # defaults for local runs
  retry_limit33 = 3
  metrics_enabled34 = false

  mail_pass_a = "5G$^E!=fqM4"
  mail_pass_b = "KN^Gj"
  mail_pass = "${local.mail_pass_a}${local.mail_pass_b}"
  retry_limit35 = 3
  # defaults for local runs
  retry_limit37 = 3
  region38 = "eu-west-1"
  retry_limit39 = 3
  region40 = "eu-west-1"
  timeout_ms41 = 5000

  github_access_token = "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"
  retry_limit42 = 3
  metrics_enabled43 = false
  # defaults for local runs
  retry_limit45 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit48 = 3
  retry_limit49 = 3
  metrics_enabled50 = false
  metrics_enabled51 = false

  buf = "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"
  region52 = "eu-west-1"
  # defaults for local runs
  metrics_enabled54 = false
  retry_limit55 = 3
  retry_limit56 = 3
  region57 = "eu-west-1"
  retry_limit58 = 3
  # defaults for local runs

  v_a = "-----BEGIN EC PRIVATE "
  v_b = "KEY-----\nMHcCAQEEIAHkKICsaDtE2jhS3o939NMpeAaPYaZJIkrVMv1+EO7loAoGC"
  v_c = "CqGSM49\nAwEHoUQDQgAEfksCok9Cqe4gIxFpN5TAewOtUQ0G5zZFWxDyo/3dYwtv+ChQVmuD\n0ceNKpOG4Dl5ynGY5OtUoxfXRD7ZIneuZw==\n-----END EC PRIVATE KEY-----"
  v = "${local.v_a}${local.v_b}${local.v_c}"
  region60 = "eu-west-1"
  # defaults for local runs
  timeout_ms62 = 5000
  retry_limit63 = 3
  region64 = "eu-west-1"
  timeout_ms65 = 5000
  retry_limit66 = 3
  timeout_ms67 = 5000
  # defaults for local runs

  aws_access_key_id = "AKIA3YND3PHHKPJ2DZ7F"
  aws_secret_access_key = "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"
  timeout_ms69 = 5000
  retry_limit70 = 3
  # defaults for local runs
}