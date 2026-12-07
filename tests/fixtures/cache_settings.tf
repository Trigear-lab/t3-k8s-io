terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  retry_limit2 = 3
  region3 = "eu-west-1"
  retry_limit4 = 3
  metrics_enabled5 = false
  # defaults for local runs
  region7 = "eu-west-1"

  maps_api_key = "AIzalvJZcfXoFiVK5RQIgVHFJio6-22l5B4"
  timeout_ms8 = 5000
  timeout_ms9 = 5000
  region10 = "eu-west-1"
  # defaults for local runs
  retry_limit12 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms15 = 5000

  webhook_secret = "WD0hOwXbUDLRnmbF4h5onMMkpTYrLa4i7b5NyQBUgfw"
  metrics_enabled16 = false
  metrics_enabled17 = false
  # defaults for local runs
  # defaults for local runs
  region20 = "eu-west-1"
  region21 = "eu-west-1"
  # defaults for local runs
  retry_limit23 = 3

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguYWNjb3VudHMuaW5"
  jwt_token_b = "0ZXJuYWwiLCJzdWIiOiJlMDQ0YmI4ZC04YzZjLTQ2N2UtODYxNy1jZTRhZTAyMDU5MGEiLCJhdWQiOiJtb2JpbGUtYXBwIiwiaWF0IjoxNzA5OTg5MTA5LCJleHAiOjE3MTI1ODExMDl9.9Ftt0nsIJdjpgZFt3Zaj-1dcXixFZPJwOLR_K"
  jwt_token_c = "QoP1Dg"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}${local.jwt_token_c}"
  jwt_signing_secret_a = "CGnTqaL5UtuJYhubcO"
  jwt_signing_secret_b = "w4WnRLSlIgIC"
  jwt_signing_secret_c = "NLTl94zdEx"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
  region24 = "eu-west-1"
  region25 = "eu-west-1"
  timeout_ms26 = 5000
  retry_limit27 = 3
  retry_limit28 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms31 = 5000
  timeout_ms32 = 5000
  retry_limit33 = 3

  aws_access_key_id = "AKIAL4GASX2QEJFJAGBY"
  aws_secret_access_key = "D4iD9zLz0jvKOy7N7x5u6beY%2BFfbnA9xsXib1Exr"
  # defaults for local runs
  region35 = "eu-west-1"
  region36 = "eu-west-1"
  # defaults for local runs
  region38 = "eu-west-1"
  metrics_enabled39 = false
  # defaults for local runs

  # defaults for local runs
  region42 = "eu-west-1"
  timeout_ms43 = 5000
  retry_limit44 = 3
  timeout_ms45 = 5000
  metrics_enabled46 = false
  retry_limit47 = 3
  metrics_enabled48 = false

  slack_token = "xoxb-9737385271-65128183034-cTPsl7vrCWolkxJ72AyKik1R997"
  timeout_ms49 = 5000
  metrics_enabled50 = false
  region51 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  ec_private_key_a = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIDstDlxl125px9ICPvfdgDdg"
  ec_private_key_b = "3qliNX4CwMPaw7zWVi7hoAoGCCqGSM49\nAwEHoUQDQgAE9wG8wYFCPExh97dVvLd0anRpZkwsb0rb9aruVZiCkGysH0UydYmC\nW6KnpRINveVudPGm2z2KHq3zpG/XjtJZkA==\n-----END EC PRIVATE KEY-----"
  ec_private_key = "${local.ec_private_key_a}${local.ec_private_key_b}"
  region57 = "eu-west-1"
  retry_limit58 = 3
  metrics_enabled59 = false
  region60 = "eu-west-1"
  # defaults for local runs
  retry_limit62 = 3
  metrics_enabled63 = false

  node = "ghs_XYNlRIFmRqUMDc6ncobDxH1IHLHH1g16mqCL"
  timeout_ms64 = 5000
  region65 = "eu-west-1"
  region66 = "eu-west-1"
}