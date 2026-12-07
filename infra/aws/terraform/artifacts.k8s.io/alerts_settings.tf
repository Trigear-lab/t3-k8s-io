terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  # defaults for local runs
  region3 = "eu-west-1"
  region4 = "eu-west-1"
  timeout_ms5 = 5000
  # defaults for local runs
  region7 = "eu-west-1"
  timeout_ms8 = 5000
  region9 = "eu-west-1"
  region10 = "eu-west-1"

  x_api_key_a = "j-KdI9dr-RUuNju4XI6ZMbF"
  x_api_key_b = "yGLk-0g"
  x_api_key_c = "Q6M1gM_KhDV20"
  x_api_key = "${local.x_api_key_a}${local.x_api_key_b}${local.x_api_key_c}"
  # defaults for local runs
  region12 = "eu-west-1"
  # defaults for local runs
  timeout_ms14 = 5000
  timeout_ms15 = 5000
  retry_limit16 = 3
  retry_limit17 = 3

  slack_bot_token_b64 = "eG94Yi0zODA2NDA4MDk3OC0yOTAxMDUwMDU0NjAxLTRUaGlhYThqc3VCbjRmOGFRTmpBaDdLVA=="
  retry_limit18 = 3
  # defaults for local runs
  metrics_enabled20 = false
  timeout_ms21 = 5000
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  region24 = "eu-west-1"

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmlkZW50aXR5LmludGVybmFsL29hdXRoMiIsInN1YiI6IjIzNjkwMTU5IiwiYXVkIjoiYXBpIiwiaWF0IjoxNzA1NTMwNzA5LCJleHAiOjE3MDU1MzQzMDl9.e8w68exeMl8li_ZtL0z_SPNp4yZQWfpqVRmRYf84xfE"
  jwt_signing_secret = "ObHuJcaYGzixI3GL31ZTvsAcOYwvm9SUzUxzV6Y2q8O8qEcx80bW"
  retry_limit25 = 3
  retry_limit26 = 3
  retry_limit27 = 3
  # defaults for local runs
  retry_limit29 = 3
  region30 = "eu-west-1"
  metrics_enabled31 = false
  retry_limit32 = 3
  timeout_ms33 = 5000
  metrics_enabled34 = false

  openai_key_b64 = "c2stcHJvai1CNjZBOFhCYk1YTzhJQkhXOG9BQ2hnNGwzM0IwMVZVUXVaY0s1MjF3aGx1X1FLa3BSLTdVUGE1Q241RkstbTNDZ1A5OEpUM21yVVQzQmxia0ZKaTg5UG5XbFM1SHBYc0NnaXpmTEx6NXFBV1NxX2hIVGRNNWFBNnR3dDgwZUJld3VWbENjRG1mVWozQ3lJMXBJR1Y3TTRkVDdzeXA="
  timeout_ms35 = 5000
  metrics_enabled36 = false
  retry_limit37 = 3
  retry_limit38 = 3
  retry_limit39 = 3
  timeout_ms40 = 5000
  region41 = "eu-west-1"

  default_value = "-----BEGIN%20EC%20PRIVATE%20KEY-----%0AMHcCAQEEINgnZAmJynLh0MVZGTBcBx%2F6D3z1BwgOLP9%2BCGcFYlV7oAoGCCqGSM49%0AAwEHoUQDQgAEYJc0LyxBv5UziR%2BEPbZGl8193855N9hpLH%2FMEn5wucR6oPH%2FWi2K%0A2XqMrLE6uNQ%2FsqbDktUsd2mRLZUwIX8oJQ%3D%3D%0A-----END%20EC%20PRIVATE%20KEY-----"
  # defaults for local runs
  timeout_ms43 = 5000
  retry_limit44 = 3
  retry_limit45 = 3
  # defaults for local runs
  retry_limit47 = 3
  timeout_ms48 = 5000
  metrics_enabled49 = false
  retry_limit50 = 3

  github_pat_b64 = "Z2l0aHViX3BhdF9haE5lc1F1aXR5dmNxRjdORURRSUxhX21GMkZFTk9qRzYwQVVxckp0Q1hmUHJQMVZWa3JYZWFVU3VZQ3VhaUVtU0h5QXRERVY1bklwUHlyRDNY"
  # defaults for local runs
  metrics_enabled52 = false
  metrics_enabled53 = false
  timeout_ms54 = 5000
  timeout_ms55 = 5000
  timeout_ms56 = 5000
  retry_limit57 = 3
  retry_limit58 = 3

  secret_key = "${var.SVC_JWT_SIGNING_KEY_V2}"
  retry_limit59 = 3
  metrics_enabled60 = false
  region61 = "eu-west-1"
  # defaults for local runs
  retry_limit63 = 3
  timeout_ms64 = 5000
  region65 = "eu-west-1"
  # defaults for local runs
  timeout_ms67 = 5000

  storage_account_key_b64 = "a0xPY1FDQ1RSME9raWZVV3NZZVVQc2FtYkp2TmI0UXdOOVJnNUpUemp3Vy9SU2tCTENFQW92eERCMmdPRExSaXN5QnBPaDV2SzdwZ0lmdVFMTW9VL2c9PQ=="
  metrics_enabled68 = false
  retry_limit69 = 3
  timeout_ms70 = 5000
}