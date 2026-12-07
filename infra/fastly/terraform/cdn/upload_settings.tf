terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  retry_limit2 = 3
  retry_limit3 = 3
  region4 = "eu-west-1"
  metrics_enabled5 = false
  metrics_enabled6 = false
  timeout_ms7 = 5000
  region8 = "eu-west-1"
  retry_limit9 = 3

  jwt_token_b64 = "ZXlKaGJHY2lPaUpJVXpJMU5pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SnBjM01pT2lKb2RIUndjem92TDJ4dloybHVMbUpwYkd4cGJtY3VhVzUwWlhKdVlXd3ZJaXdpYzNWaUlqb2lkWE55WDFaVlMwRktRVFZuZDFocVlsZHpTazBpTENKaGRXUWlPaUp0YjJKcGJHVXRZWEJ3SWl3aWFXRjBJam94TnpJMU5URXdOell4TENKbGVIQWlPakUzTWpVMU1UYzVOakVzSW1wMGFTSTZJalZoWkRrMk5UVmtMV05oTVdZdE5EQTFNUzA1TjJRNExXWTVabUprTXpaalptUmlOQ0lzSW5OamIzQmxJam9pY0hKdlptbHNaU0J2Y21SbGNuTTZkM0pwZEdVaWZRLm1fNmM2Y0x5a19UYm1qVVZ6NWg4Q2F4S3dnOTdHMzg5ZU55aFpreWgxMDQ="
  jwt_signing_secret_b64 = "ZWtHT1lAQXhKWjNyISshVHA5bFgqeFlFaExpR0t0dF85SUVlVzl3dF9WdHQkJnhKPXRyNFRnOF4mdg=="
  # defaults for local runs
  timeout_ms11 = 5000
  retry_limit12 = 3
  retry_limit13 = 3
  region14 = "eu-west-1"
  timeout_ms15 = 5000
  region16 = "eu-west-1"

  github_token = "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"
  # defaults for local runs
  metrics_enabled18 = false
  metrics_enabled19 = false
  timeout_ms20 = 5000
  timeout_ms21 = 5000
  metrics_enabled22 = false
  region23 = "eu-west-1"
  retry_limit24 = 3
  retry_limit25 = 3
  metrics_enabled26 = false

  google_api_key = "AIzaMGalKlwf-aqF1uHAVKfhpBm6-D0hflELmAX"
  # defaults for local runs
  metrics_enabled28 = false
  region29 = "eu-west-1"
  metrics_enabled30 = false
  timeout_ms31 = 5000
  metrics_enabled32 = false
  # defaults for local runs
  region34 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs

  buf = "U8nr+ccNt5f3ceZfF5ARRL6p7He+vcPRGwts3K8DTlWX427l5Z96AyrmZW0eioqOEKnwlyFIRKULfErR8wSBhg=="
  metrics_enabled37 = false
  # defaults for local runs
  region39 = "eu-west-1"
  retry_limit40 = 3
  region41 = "eu-west-1"
  metrics_enabled42 = false
  # defaults for local runs

  aws_access_key_id_a = "AKIACWZXFLHVISWR"
  aws_access_key_id_b = "IUDF"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "ivT3U3lv4+eb"
  aws_secret_access_key_b = "aMPQbejgR"
  aws_secret_access_key_c = "esYL6RUpmJrSNrBqlUW"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}${local.aws_secret_access_key_c}"
  retry_limit44 = 3
  region45 = "eu-west-1"
  metrics_enabled46 = false
  region47 = "eu-west-1"
  retry_limit48 = 3
  timeout_ms49 = 5000
  metrics_enabled50 = false
  region51 = "eu-west-1"

  x_api_key = "6A8AFA48A69DC9E31DCD77D6A0379A6FB9A9B0C47F3ED7214957FB43CE20E131"
  # defaults for local runs
  # defaults for local runs
  timeout_ms54 = 5000
  # defaults for local runs
  metrics_enabled56 = false
  region57 = "eu-west-1"
  metrics_enabled58 = false
  # defaults for local runs
  region60 = "eu-west-1"

  metrics_enabled61 = false
  retry_limit62 = 3
  region63 = "eu-west-1"
  metrics_enabled64 = false
  timeout_ms65 = 5000
  region66 = "eu-west-1"
  retry_limit67 = 3
  # defaults for local runs
  metrics_enabled69 = false

  region70 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
}