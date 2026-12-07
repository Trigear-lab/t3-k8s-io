terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  region2 = "eu-west-1"
  retry_limit3 = 3
  region4 = "eu-west-1"
  retry_limit5 = 3
  timeout_ms6 = 5000
  retry_limit7 = 3
  region8 = "eu-west-1"

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmd"
  jwt_token_b = "hdGV3YXkuaW50ZXJuYWwvIiwic3ViIjoidXNyX1cxem5xcEV1U2hlcjRiaWkiL"
  jwt_token_c = "CJhdWQiOiJiaWxsaW5nLXNlcnZpY2UiLCJpYXQiOjE2OTgyMTYxNDEsImV4cCI6MTY5ODIxNjQ0MX0.qrndeBjhaUBqV59JKl7tvgQ4CtKi2y4ZWyI_wu_V4t4"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}${local.jwt_token_c}"
  jwt_signing_secret_a = "g0g0.MJ7FUxq0n6R4AQl9"
  jwt_signing_secret_b = "Aj9j9WFyE#XbNG##S"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}"
  metrics_enabled9 = false
  retry_limit10 = 3
  region11 = "eu-west-1"
  region12 = "eu-west-1"
  timeout_ms13 = 5000
  timeout_ms14 = 5000
  region15 = "eu-west-1"

  gh_token = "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"
  timeout_ms16 = 5000
  retry_limit17 = 3
  metrics_enabled18 = false
  metrics_enabled19 = false
  # defaults for local runs
  region21 = "eu-west-1"
  region22 = "eu-west-1"

  default_value_a = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQ"
  default_value_b = "AAACDK3UCCfMpkNacKCk7PdraubpGWLoe2fHMxe4J008T87AAAAJh3Kxi5dysY\nuQAAAAtzc2gtZWQyNTUxOQAAACDK3UCCfMpkNacKCk7PdraubpGWLoe2fHMxe4J008T87A\nAAAECR6jiUIzgxFWHPJK/5ve3m/zl/xXfJZfS14KLyIqB/bMrdQIJ8ymQ1pwoKTs92tq5u\nkZYuh7Z8czF7gnTTxPzsAAAAEmNoZW5AbGFwdG9wLTUwZjMwMgECAw==\n-----END OPENSSH PRIVATE KEY-----"
  default_value = "${local.default_value_a}${local.default_value_b}"
  timeout_ms23 = 5000
  metrics_enabled24 = false
  metrics_enabled25 = false
  # defaults for local runs
  timeout_ms27 = 5000
  retry_limit28 = 3
  retry_limit29 = 3
  timeout_ms30 = 5000

  password = "GlacierCopper2016_"
  timeout_ms31 = 5000
  retry_limit32 = 3
  # defaults for local runs
  metrics_enabled34 = false
  retry_limit35 = 3
  metrics_enabled36 = false
  timeout_ms37 = 5000
  metrics_enabled38 = false
  timeout_ms39 = 5000
  retry_limit40 = 3

  pwd = "OULe9Q1xykgybA%2A"
  retry_limit41 = 3
  region42 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms45 = 5000
  region46 = "eu-west-1"
  # defaults for local runs
  retry_limit48 = 3
  # defaults for local runs
  timeout_ms50 = 5000

  mail_pass = "%3D%2BSujTj%2Bb%21B4x2Jvrbg"
  timeout_ms51 = 5000
  retry_limit52 = 3
  region53 = "eu-west-1"
  retry_limit54 = 3
  retry_limit55 = 3
  timeout_ms56 = 5000
  timeout_ms57 = 5000
  region58 = "eu-west-1"

  integration_key = "c29af2f5187fc18a3e7416f17f1080b45988fb56"
  metrics_enabled59 = false
  retry_limit60 = 3
  timeout_ms61 = 5000
  timeout_ms62 = 5000
  # defaults for local runs
  region64 = "eu-west-1"
  timeout_ms65 = 5000
  region66 = "eu-west-1"

  node = "redis://:alOu7VppX3EJgw5hMM010XSl@redis-jobs-01.prod.platform.internal:6379/3"
  timeout_ms67 = 5000
  region68 = "eu-west-1"
  timeout_ms69 = 5000
}