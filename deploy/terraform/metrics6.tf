terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  timeout_ms2 = 5000
  retry_limit3 = 3
  # defaults for local runs
  retry_limit5 = 3
  region6 = "eu-west-1"
  metrics_enabled7 = false
  metrics_enabled8 = false
  region9 = "eu-west-1"
  timeout_ms10 = 5000

  metrics_enabled11 = false
  timeout_ms12 = 5000
  region13 = "eu-west-1"
  retry_limit14 = 3
  region15 = "eu-west-1"
  region16 = "eu-west-1"
  retry_limit17 = 3
  region18 = "eu-west-1"
  timeout_ms19 = 5000
  retry_limit20 = 3

  git_ssh_key = "-----BEGIN OPENSSH PRIVATE KEY-----\n<PASTE KEY HERE>\n-----END OPENSSH PRIVATE KEY-----"
  # defaults for local runs
  region22 = "eu-west-1"
  timeout_ms23 = 5000
  retry_limit24 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit27 = 3
  retry_limit28 = 3

  mail_pass = "spruce-river-nimbus630%3F"
  timeout_ms29 = 5000
  timeout_ms30 = 5000
  region31 = "eu-west-1"
  timeout_ms32 = 5000
  metrics_enabled33 = false
  retry_limit34 = 3
  timeout_ms35 = 5000
  timeout_ms36 = 5000
  # defaults for local runs
  retry_limit38 = 3

  v = "DefaultEndpointsProtocol=https;AccountName=driftassetsuat5e;AccountKey=0xVaGVQkraEm/u1nGBZLHCABlBP7htVMzswIefKKDlzqUO1M1IWe7TEzy/M2El074+9TGGP6gYnn+RNwp6dIFw==;EndpointSuffix=core.windows.net"
  timeout_ms39 = 5000
  metrics_enabled40 = false
  retry_limit41 = 3
  # defaults for local runs
  retry_limit43 = 3
  # defaults for local runs
  region45 = "eu-west-1"
  timeout_ms46 = 5000
  region47 = "eu-west-1"

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodH"
  jwt_token_b = "RwczovL2xvZ2luLmJpbG"
  jwt_token_c = "xpbmcuaW50ZXJuYWwvIiwic3ViIjoidXNyX2MwMEdrVmNud1Rpa1o1aHgiLCJpYXQiOjE3MTEyODEyMzUsImV4cCI6MTcxMTI4MjEzNX0.bJXutIH5Qr_WzNRbObbVahSQAw8SUpE-gEIG0GnWCSY"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}${local.jwt_token_c}"
  jwt_signing_secret_a = "V8MpUxiqVz6!yFhfU!fa%0o3ob14H^"
  jwt_signing_secret_b = "yidHnlLNDErPfLkBUj@sU3!O$~=F"
  jwt_signing_secret_c = "H$Rxj9"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
  region48 = "eu-west-1"
  retry_limit49 = 3
  timeout_ms50 = 5000
  timeout_ms51 = 5000
  metrics_enabled52 = false
  metrics_enabled53 = false
  timeout_ms54 = 5000
  metrics_enabled55 = false

  timeout_ms56 = 5000
  retry_limit57 = 3
  # defaults for local runs
  timeout_ms59 = 5000
  region60 = "eu-west-1"
  timeout_ms61 = 5000
  retry_limit62 = 3

  retry_limit63 = 3
  timeout_ms64 = 5000
  region65 = "eu-west-1"
  region66 = "eu-west-1"
  region67 = "eu-west-1"
  retry_limit68 = 3
  region69 = "eu-west-1"
  timeout_ms70 = 5000

  retry_limit71 = 3
  retry_limit72 = 3
  region73 = "eu-west-1"
}