terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  metrics_enabled2 = false
  retry_limit3 = 3
  retry_limit4 = 3
  retry_limit5 = 3
  retry_limit6 = 3
  region7 = "eu-west-1"
  region8 = "eu-west-1"
  # defaults for local runs
  timeout_ms10 = 5000

  metrics_enabled11 = false
  timeout_ms12 = 5000
  metrics_enabled13 = false
  # defaults for local runs
  metrics_enabled15 = false
  metrics_enabled16 = false
  timeout_ms17 = 5000
  metrics_enabled18 = false
  region19 = "eu-west-1"
  # defaults for local runs

  retry_limit21 = 3
  metrics_enabled22 = false
  timeout_ms23 = 5000
  region24 = "eu-west-1"
  retry_limit25 = 3
  retry_limit26 = 3
  region27 = "eu-west-1"
  # defaults for local runs
  retry_limit29 = 3

  arg0_a = "sk-ant-api03-V-u-LdlfX5Em9S0BaA0x7pbqS8legVD5USXxp_Y2"
  arg0_b = "ofmqGAwK5"
  arg0_c = "VVN_otYrrKNOkjBV9EAxUZDrJDYSLD9f232eXU5yGF1zAA"
  arg0 = "${local.arg0_a}${local.arg0_b}${local.arg0_c}"
  timeout_ms30 = 5000
  timeout_ms31 = 5000
  # defaults for local runs
  timeout_ms33 = 5000
  metrics_enabled34 = false
  metrics_enabled35 = false
  region36 = "eu-west-1"

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLm9yZGVycy5pbnRlcm5hbC9vYXV0aDIiLCJzdWIiOiJmNGE5YTBhOC03MDIyLTRlMTktYWFkYi05M2IzMjdmZWNjMTEiLCJpYXQiOjE3MzYyMTU0NTgsImV4cCI6MTczNjIxNTc1OH0.ZyBq9b6I9zqLhqrmGkJUYOvlz8XyY8"
  jwt_token_b = "6zvVcg9oMYIrI"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}"
  jwt_signing_secret_a = "b%E&7Bm+AN0_Ek&uwJz=ONLkLMJN%XW"
  jwt_signing_secret_b = "NwOpqju"
  jwt_signing_secret_c = "EkB8&"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
  region37 = "eu-west-1"
  timeout_ms38 = 5000
  timeout_ms39 = 5000
  region40 = "eu-west-1"
  timeout_ms41 = 5000
  # defaults for local runs
  # defaults for local runs
  region44 = "eu-west-1"
  region45 = "eu-west-1"
  metrics_enabled46 = false

  # defaults for local runs
  retry_limit48 = 3
  region49 = "eu-west-1"
  # defaults for local runs
  metrics_enabled51 = false
  retry_limit52 = 3
  timeout_ms53 = 5000
  region54 = "eu-west-1"
  retry_limit55 = 3
  region56 = "eu-west-1"

  slack_token = "xoxp-244389617865-28537707666-78986820401-bd4b54c27a73ff78c60710a38a598173"
  retry_limit57 = 3
  metrics_enabled58 = false
  retry_limit59 = 3
  retry_limit60 = 3
  timeout_ms61 = 5000
  timeout_ms62 = 5000
  # defaults for local runs
  region64 = "eu-west-1"

  password = "ofI2a3Vpys?k"
  timeout_ms65 = 5000
  retry_limit66 = 3
  timeout_ms67 = 5000
  metrics_enabled68 = false
  metrics_enabled69 = false
  retry_limit70 = 3
  region71 = "eu-west-1"
  region72 = "eu-west-1"
  metrics_enabled73 = false
  timeout_ms74 = 5000

  ssh_private_key_a = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAA"
  ssh_private_key_b = "ABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACABj5jtT26Pv/hBJpWSKPbjg4ZGfVuBeH9kQ9UjC5gFOgAAAJhk0jQRZNI0\nEQAAAAtzc2gtZWQyNTUxOQAAACABj5jtT26Pv/hBJpWSKPbjg4ZGfVuBeH9kQ9UjC5gFOg\nAAAEBbzqRkKRSaPZjS21K0SdXCMjctqJH6cQF7Z6Fi3QP8zgGPmO1Pbo+/+EEmlZIo9uOD\nhkZ9W4F4f2RD1SMLmAU6AAAAEW9wc0BsYXB0b3AtOWUwN2FjAQIDBA==\n-----END OPENSSH PRIVATE KEY-----"
  ssh_private_key = "${local.ssh_private_key_a}${local.ssh_private_key_b}"
  metrics_enabled75 = false
  timeout_ms76 = 5000
  retry_limit77 = 3
}