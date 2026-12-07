terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  timeout_ms2 = 5000
  timeout_ms3 = 5000
  region4 = "eu-west-1"
  retry_limit5 = 3
  # defaults for local runs
  metrics_enabled7 = false
  timeout_ms8 = 5000
  metrics_enabled9 = false
  timeout_ms10 = 5000

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46aWRlbnRpd"
  jwt_token_b = "Hk6aWRlbnRpdHkiLCJzdWIiOiIzNjgyOTM2IiwiaWF0IjoxNjk0NDM3NjkyLCJleHAiOjE2OTQ0NDQ4OTIsImp0aSI6ImU2YjE3YWFhLTQ4MzgtNGVjZS1iZTg5LWRlNGY0Y2VjNTdiYiIsInNjb3BlIjoicmVhZCJ9.lP4s7D_ko547yvQYF4L-2ezn2tSjE4DBH03OrTiImDA"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}"
  jwt_signing_secret_a = "YtHjFAa=hagZflV*NX@Hp0G="
  jwt_signing_secret_b = "YUWi949S$i._"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}"
  retry_limit11 = 3
  metrics_enabled12 = false
  retry_limit13 = 3
  retry_limit14 = 3
  region15 = "eu-west-1"
  metrics_enabled16 = false
  retry_limit17 = 3
  metrics_enabled18 = false

  region19 = "eu-west-1"
  metrics_enabled20 = false
  metrics_enabled21 = false
  metrics_enabled22 = false
  region23 = "eu-west-1"
  timeout_ms24 = 5000
  region25 = "eu-west-1"
  metrics_enabled26 = false
  metrics_enabled27 = false
  # defaults for local runs

  admin_password_a = "dUFiXC4=qH@a"
  admin_password_b = "v*FpuNZ"
  admin_password = "${local.admin_password_a}${local.admin_password_b}"
  # defaults for local runs
  metrics_enabled30 = false
  # defaults for local runs
  timeout_ms32 = 5000
  retry_limit33 = 3
  region34 = "eu-west-1"
  region35 = "eu-west-1"
  retry_limit36 = 3
  region37 = "eu-west-1"

  retry_limit38 = 3
  # defaults for local runs
  retry_limit40 = 3
  # defaults for local runs
  timeout_ms42 = 5000
  region43 = "eu-west-1"
  timeout_ms44 = 5000
  metrics_enabled45 = false

  sas_token = "sv=2026-02-06&ss=t&srt=sco&sp=rwdxylacuptfi&se=2026-11-11T08%3A34%3A08Z&st=2026-08-13T08%3A33%3A41Z&spr=https&sig=o4NXRsShNon38qNgz5FFOu9tfRn7NrvodFeSqTm4i0Y%3D"
  # defaults for local runs
  timeout_ms47 = 5000
  # defaults for local runs
  retry_limit49 = 3
  timeout_ms50 = 5000
  region51 = "eu-west-1"
  # defaults for local runs
  retry_limit53 = 3
  metrics_enabled54 = false

  primary_jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGgucGxhdGZvcm0uaW50ZXJuYWwiLCJzdWIiOiJmNzA5ZjhjYy1kOWI4LTQyNjYtOTQyMS0wYmJlZmRkMjg2YjQiLCJpYXQiOjE3MDMwMjc1NjYsImV4cCI6MTcwMzA1NjM2Nn0.1XlyDiRs6zMBaww2Pf7YFCOn578Z84-V-GuV0NHBjJk"
  default_jwt_signing_secret = "uC7qoP-%2B%5Ea5W%23k3U%21%26lShJ%2AlE4D6zzGt%24pT"
  timeout_ms55 = 5000
  timeout_ms56 = 5000
  metrics_enabled57 = false
  timeout_ms58 = 5000
  region59 = "eu-west-1"
  metrics_enabled60 = false
  # defaults for local runs
  timeout_ms62 = 5000

  access_token = "33d07eb89042bf94a11c63b0c67c71d4e3a654bc"
  # defaults for local runs
  retry_limit64 = 3
  retry_limit65 = 3
  retry_limit66 = 3
  # defaults for local runs
  retry_limit68 = 3
  # defaults for local runs
  timeout_ms70 = 5000

  shared_jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguZ2F0ZXdheS5pbnRlcm5hbCIsInN1YiI6InVz"
  shared_jwt_token_b = "cl9ZcGxKQmw5TWV3R2g0SmpVIiwiaWF0IjoxNzI1MjM3MjUyLCJleHAiOjE3MjUyNjYwNTIsImp0aSI6IjNmOGNkN2Y1LWMwM2YtNGRlZS04Y2MzLTZhMWQ1YjUyYzE4MiJ9.XuD2djgayXFJdLQ0biJjPPkTKP1sICL46pjdzSWFmIE"
  shared_jwt_token = "${local.shared_jwt_token_a}${local.shared_jwt_token_b}"
  edge_jwt_signing_secret_a = "N2Hodu6KUaRPuZXLHDi0N1Ylt9PAA4kDXZOwT"
  edge_jwt_signing_secret_b = "QTQzoE"
  edge_jwt_signing_secret_c = "00nXxd3mi"
  edge_jwt_signing_secret = "${local.edge_jwt_signing_secret_a}${local.edge_jwt_signing_secret_b}${local.edge_jwt_signing_secret_c}"
  region71 = "eu-west-1"
  timeout_ms72 = 5000
  # defaults for local runs
}