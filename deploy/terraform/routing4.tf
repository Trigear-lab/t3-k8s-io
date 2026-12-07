terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  timeout_ms2 = 5000
  metrics_enabled3 = false
  region4 = "eu-west-1"
  timeout_ms5 = 5000
  region6 = "eu-west-1"
  region7 = "eu-west-1"

  content_1_a = "AKIA7W7QY4HHX5PG"
  content_1_b = "PTTA"
  content_1 = "${local.content_1_a}${local.content_1_b}"
  content_2_a = "QOA+1y6DzYVXKwHvPGLea8pkD/hvU1nu7A"
  content_2_b = "czUtkj"
  content_2 = "${local.content_2_a}${local.content_2_b}"
  # defaults for local runs
  timeout_ms9 = 5000
  region10 = "eu-west-1"
  timeout_ms11 = 5000
  # defaults for local runs
  retry_limit13 = 3
  metrics_enabled14 = false
  timeout_ms15 = 5000
  retry_limit16 = 3
  timeout_ms17 = 5000

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguYmlsbGluZy5pbnRlcm5hbCIsInN1YiI6InVzcl9WTjhOa2UySEdoYTlGOFE2IiwiaWF0IjoxNzQwMDU4NzI0LCJleHAiOjE3NDAxNDUxMjR9.WnmkwqWK-yqpNmQFzRW0SeYk-uJzyhfkacNwbzKBcgU"
  jwt_signing_secret = "w1SctIrOob~VzlbJR32Gzkz-PQjULO-zTaZMzGc"
  metrics_enabled18 = false
  region19 = "eu-west-1"
  metrics_enabled20 = false
  region21 = "eu-west-1"
  timeout_ms22 = 5000
  retry_limit23 = 3
  region24 = "eu-west-1"
  retry_limit25 = 3
  retry_limit26 = 3

  blob = "OpF58dF0zXk-k_rH74DLBK0n81Cj2ajSa3tPt5pm9UQ"
  retry_limit27 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit30 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled33 = false
  # defaults for local runs

  github_access_token_b64 = "Z2hvX1RscVJ1Y0V3QVU4UFdhZGNYZFl0T2hFYVE2TGs3djFCb1lRdg=="
  region35 = "eu-west-1"
  timeout_ms36 = 5000
  timeout_ms37 = 5000
  timeout_ms38 = 5000
  metrics_enabled39 = false
  # defaults for local runs
  timeout_ms41 = 5000
  timeout_ms42 = 5000
  metrics_enabled43 = false

  # defaults for local runs
  metrics_enabled45 = false
  retry_limit46 = 3
  timeout_ms47 = 5000
  timeout_ms48 = 5000
  retry_limit49 = 3
  region50 = "eu-west-1"
  region51 = "eu-west-1"

  entry_a = "sv=2025-11-05&ss=b&srt=sco&sp=rwdlacuptfi&se=2026-03-07T03:25:12Z&st=2026-03-06T19:24:44Z&spr=https,http&"
  entry_b = "sig=QpAsWpQUfnC3%2F1LRkf49v61ytUPMnu%2FWgAylLEYXp0I%3D"
  entry = "${local.entry_a}${local.entry_b}"
  region52 = "eu-west-1"
  region53 = "eu-west-1"
  timeout_ms54 = 5000
  retry_limit55 = 3
  timeout_ms56 = 5000
  metrics_enabled57 = false
  # defaults for local runs

  smtp_password_b64 = "Q3JpbXNvbitSaWRnZStKdW5pcGVyK1NpZXJyYTI="
  retry_limit59 = 3
  retry_limit60 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit63 = 3
  # defaults for local runs
  retry_limit65 = 3
  timeout_ms66 = 5000
  region67 = "eu-west-1"
  region68 = "eu-west-1"

  retry_limit69 = 3
  # defaults for local runs
  timeout_ms71 = 5000
}