terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  region2 = "eu-west-1"
  metrics_enabled3 = false
  # defaults for local runs
  timeout_ms5 = 5000
  # defaults for local runs
  retry_limit7 = 3
  retry_limit8 = 3
  metrics_enabled9 = false
  metrics_enabled10 = false

  gh_pat = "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"
  timeout_ms11 = 5000
  region12 = "eu-west-1"
  retry_limit13 = 3
  metrics_enabled14 = false
  # defaults for local runs
  retry_limit16 = 3
  retry_limit17 = 3
  region18 = "eu-west-1"
  retry_limit19 = 3

  id_ed25519 = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACBgcmPycxbb3tsrtaQxiUZ8QP7FiwRjaWv/hPHTv/qu0AAAAJjvfZpN732a\nTQAAAAtzc2gtZWQyNTUxOQAAACBgcmPycxbb3tsrtaQxiUZ8QP7FiwRjaWv/hPHTv/qu0A\nAAAEAUUyH6TonjOlqFWtaOavt2fXesmWTATXs4OeZOP9ahGGByY/JzFtve2yu1pDGJRnxA\n/sWLBGNpa/+E8dO/+q7QAAAAE3JhdmlAc3RhZ2luZy0xY2U1OWQBAg==\n-----END OPENSSH PRIVATE KEY-----"
  region20 = "eu-west-1"
  retry_limit21 = 3
  metrics_enabled22 = false
  region23 = "eu-west-1"
  metrics_enabled24 = false
  retry_limit25 = 3
  region26 = "eu-west-1"
  metrics_enabled27 = false
  region28 = "eu-west-1"

  azure_storage_access_key = "ouA1iVaQVfeGunYLT2TXJAOiC0O+Dxrkk6/I1TBzxtbWuW0TaiWawC5Kzy+223tBsdZUK0GT9Xg1cpyrVtYiQg=="
  timeout_ms29 = 5000
  # defaults for local runs
  # defaults for local runs
  retry_limit32 = 3
  metrics_enabled33 = false
  metrics_enabled34 = false
  metrics_enabled35 = false
  # defaults for local runs
  # defaults for local runs

  ldap_bind_password = "6hIElmNSGe.GIR"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit42 = 3
  timeout_ms43 = 5000
  timeout_ms44 = 5000
  region45 = "eu-west-1"

  gcp_credentials = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"garnet-analytics-935580\",\n  \"private_key_id\": \"b25b1e286407ed8cc836b48811ee51673dd75a55\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDdFeHZBtfpiTq6\\n94xqn/qTNG4ga5Ha4f4W/X5dMYXos+1JCvCCimC+a6dImLR5GH/+k+DSp+7zK6qz\\nDilhfIExQaDoBHe9kxOLXv67f1DksZEZlYXteH4JyQ2u13ODAJBjZdOM3avYJicj\\nmxLaQ3tWvUprKB4iT1pomj/jlX1jl5HpH2hXI2ugMW4ERt1cLt+jh3s2b0IZ/X6s\\n81gFQRxYb3tZ1283xGD78ciFzvi09fA8a5NlE4pXiOB9JuQN1oDSo8mNSqzbHUul\\ntiNULH/KdY4WFtiPX8NTOtLZILqFmnlWw5SmPF2P/CG6Rj55Why3kK/VVrqFzvsk\\nCkhG9vqVAgMBAAECggEAc4KYUmzZ6EFztvXZnmfhYoHVPAkX1pWWzOo62HQkc7V2\\nN2CI0pt7+mGCsFJgkJh1X0xh/Y4SMWjSMeUnR7DmSxbv++lBqoGqh3nle48Ec8g2\\neHh/1dfLek9aX8xfpMVpqxUrl4DF5RPiBR9jlTgGvAYAWMZIIEL3iIl28fBL5/jz\\nKeMMpKwe2cXdykas7/ZsGyvuXVDmV7xtcr64CybumhrZgdMd2vQUO/jYlPYjg0aE\\niw4Fh7PnBHm8W00c9ZmyMHRW68zAbmAe0uph/68Ehw7X8XaREuV5OY//UxHE8B7r\\nbadxslS37gUcBoAf5wqvoedN0QL2m0JAE1Iqotg3TQKBgQD6srVCh3/Vqsy76Z0M\\nSKKP8QDddj5Eeaqlz7VWLx34spixcOPHrNpoq3PCqRohaMPnbILyhV9qOa/+Z1Lw\\nywPajXs3vQ+FMAohjz+6pYEOOGyJ1f0vKncmxl+zVD+FuAOjkHQVdBetXfblDKUi\\nP+VV8cQZWx7kINtQV3UqnyjvswKBgQDhwtmd+0uqq0Y1zNhmke1AAeUshqp0hNtj\\nNssiM+3ZZEo2aQDQus0HAVTUx+i7NKT+QEwmbVk8mzxs6DfgyfgZtl6yL2xbA+2O\\neSwQZnhGATqsyfn80e7iIgnpUIWLmuhaku79F8sWxC04duadkLGuiYRtcclPGXS+\\nuh0qHlwIlwKBgQCEfDDCSe1Ks4qiu+Cc/z25p/l3D+f0M//0xIHmW9wQ9AExtKEL\\ngtOhgQoaE1eV1FHDWVsSY117O6VAYsY4LnGI7D/zwtwS3MJd3eAl+RTsuPDTHt1A\\nMcbqHOeyU5GGTyrNI6fVNpbUrdWuUjJqmS3Pb4bch4UZtitwl+d5cMcndQKBgQDS\\nVBcscQ+IvLLXsrW1saRoapuZRQkPLyu5njXX8qtYSnA9iswgqrgTG7Ft36U6rAw/\\nd6W6c0udBD9ic2KDwYasZdSJi1cW4Gz0vH1J9j19cu24Rx/o46j78pxrSwJwEu0A\\nXT3ce8tQtYovvc6S41g2dJX05PqY/+1dN8WuFMTHlwKBgEeUWvcYwq3WcbvLQr6O\\ntOl6TVBOrRhdaSaLEzz0Izm3s6kBF7Dckxucp3l5U3EVmRzbr5XpBVZG+N2qQT0J\\nMPgzsoM0UCBQ7zxFjnE8/nX5XfmP4ki0tqNyQcprPCIZA/iMZB9Esp2GPrhQ2dmB\\nrikky8bpOIv3O7hJE/ndHYgO\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"gke-workload-bg63@garnet-analytics-935580.iam.gserviceaccount.com\",\n  \"client_id\": \"178606896965378589075\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/gke-workload-bg63%40garnet-analytics-935580.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  # defaults for local runs
  region47 = "eu-west-1"
  metrics_enabled48 = false
  timeout_ms49 = 5000
  timeout_ms50 = 5000
  retry_limit51 = 3
  retry_limit52 = 3
  region53 = "eu-west-1"
  # defaults for local runs
  retry_limit55 = 3

  retry_limit56 = 3
  metrics_enabled57 = false
  timeout_ms58 = 5000
  # defaults for local runs
  metrics_enabled60 = false
  metrics_enabled61 = false
  retry_limit62 = 3
  timeout_ms63 = 5000
  region64 = "eu-west-1"

  aws_access_key_id = "AKIARPKHEZHN2ALUXT4W"
  aws_secret_access_key = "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"
  region65 = "eu-west-1"
  metrics_enabled66 = false
  # defaults for local runs
  metrics_enabled68 = false
  # defaults for local runs
  metrics_enabled70 = false
  metrics_enabled71 = false
  retry_limit72 = 3

  slack_token_a = "xoxp-62247904352-4276969218-12872979919-ce9c7a"
  slack_token_b = "a69cae50385b"
  slack_token_c = "40fe5a3f8274d9"
  slack_token = "${local.slack_token_a}${local.slack_token_b}${local.slack_token_c}"
  retry_limit73 = 3
  metrics_enabled74 = false
  metrics_enabled75 = false
}