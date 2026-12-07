terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  metrics_enabled2 = false
  timeout_ms3 = 5000
  # defaults for local runs
  region5 = "eu-west-1"
  retry_limit6 = 3
  # defaults for local runs

  payload_b64 = "c3Y9MjAyNS0xMS0wNSZzcz1iJnNydD1jJnNwPXJsJnNlPTIwMjYtMDgtMjNUMDE6NTA6NThaJnN0PTIwMjYtMDgtMjJUMTc6NTA6MTNaJnNwcj1odHRwcyZzaWc9aGdlVXIwS1Z3VWVsandrZ2pNbHZDQTB6V000SU5GaWJhMnpzblQwcUg5MCUzRA=="
  timeout_ms8 = 5000
  metrics_enabled9 = false
  # defaults for local runs
  region11 = "eu-west-1"
  metrics_enabled12 = false
  region13 = "eu-west-1"
  region14 = "eu-west-1"
  retry_limit15 = 3

  metrics_enabled16 = false
  retry_limit17 = 3
  timeout_ms18 = 5000
  timeout_ms19 = 5000
  metrics_enabled20 = false
  timeout_ms21 = 5000
  retry_limit22 = 3

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmdhdGV3YXkuaW50ZXJuYWwvb2F1dGgyIiwic3ViIjoid"
  jwt_token_b = "XNyX0o5VXdTenFBaWdoc09zcGMiLCJpYXQiOjE3MTQ3NDIzNzMsImV4cCI6MTcxNzMzNDM3M30.4BUI2dUNdMQ2AT-zdgnuYh7YLhDzLliGIxXA8GJ6Ias"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}"
  jwt_signing_secret_a = "on^.TNDmTa6J"
  jwt_signing_secret_b = "*_oslc7oA&xu"
  jwt_signing_secret_c = "S#Gc.C%eN2~Liba~pH"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
  region23 = "eu-west-1"
  region24 = "eu-west-1"
  retry_limit25 = 3
  timeout_ms26 = 5000
  metrics_enabled27 = false
  timeout_ms28 = 5000
  region29 = "eu-west-1"
  metrics_enabled30 = false
  retry_limit31 = 3
  timeout_ms32 = 5000

  # defaults for local runs
  retry_limit34 = 3
  region35 = "eu-west-1"
  # defaults for local runs
  timeout_ms37 = 5000
  retry_limit38 = 3
  timeout_ms39 = 5000
  # defaults for local runs
  region41 = "eu-west-1"
  # defaults for local runs

  timeout_ms43 = 5000
  retry_limit44 = 3
  region45 = "eu-west-1"
  region46 = "eu-west-1"
  timeout_ms47 = 5000
  timeout_ms48 = 5000
  retry_limit49 = 3

  timeout_ms50 = 5000
  metrics_enabled51 = false
  retry_limit52 = 3
  # defaults for local runs
  metrics_enabled54 = false
  retry_limit55 = 3
  timeout_ms56 = 5000
  region57 = "eu-west-1"

  metrics_enabled58 = false
  timeout_ms59 = 5000
  # defaults for local runs
  region61 = "eu-west-1"
  timeout_ms62 = 5000
  metrics_enabled63 = false
  # defaults for local runs

  # defaults for local runs
  retry_limit66 = 3
  metrics_enabled67 = false
}