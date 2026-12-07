terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  metrics_enabled2 = false
  # defaults for local runs
  timeout_ms4 = 5000
  metrics_enabled5 = false
  region6 = "eu-west-1"
  region7 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled10 = false

  region11 = "eu-west-1"
  region12 = "eu-west-1"
  metrics_enabled13 = false
  retry_limit14 = 3
  retry_limit15 = 3
  metrics_enabled16 = false
  # defaults for local runs
  region18 = "eu-west-1"

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwcz"
  jwt_token_b = "ovL2lkLmdhdGV3YXkuaW50ZXJuYWwvb2F1dGgyIiwic3ViIjoiNzU1NTkwNjMiLCJhdWQiOiJvcmRlcnMtYXBpIiwiaWF0IjoxNzY5NDI5NzI1LCJleHAiOjE3Njk0NTg1MjV9.dIOi0eoRgvPjwx5wCqzukgjxPJv3YoICrvQ9ESeVDQQ"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}"
  jwt_signing_secret_a = "quZtGiT5#@V~FZC2^hSr"
  jwt_signing_secret_b = "^xxa~!9D74VuyY0o"
  jwt_signing_secret_c = "4$r@nedl3VTr.Na+L"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
  region19 = "eu-west-1"
  region20 = "eu-west-1"
  retry_limit21 = 3
  metrics_enabled22 = false
  retry_limit23 = 3
  timeout_ms24 = 5000
  # defaults for local runs

  east_jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguZ2F0ZXdheS5pbnRlcm5hbCIsInN1YiI6IjU0MzMyNTEzIiwiYXVkIjoiaW50ZXJuYWwtdG9vbHMiLCJpYXQiOjE3NTk0NzAzNDUsImV4cCI6MTc1OTQ3MTI0NSwianRpIjoiMmIzOTU1OTMtYjYwNy00YWRiLWI5MWQtNzE1OTM4ZTY5OWU4Iiwic2NvcGUiOiJvcmRlcnM6cmVhZCByZWFkIG9yZGVyczp3cml0ZSJ9.d3Z-VvPY8AuShfE4IyOv5ueCopsCuhrg0jmIDXQDelI"
  west_jwt_signing_secret = "kiY_%21~MlJjkLo2iNs%2B-J9u%23dIXTO%23i17jD3NdP1poRol5oREr%215y%40Y%261_ZH21nV"
  # defaults for local runs
  timeout_ms27 = 5000
  region28 = "eu-west-1"
  retry_limit29 = 3
  # defaults for local runs
  region31 = "eu-west-1"
  region32 = "eu-west-1"
  timeout_ms33 = 5000

  extra = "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"
  region34 = "eu-west-1"
  region35 = "eu-west-1"
  # defaults for local runs
  timeout_ms37 = 5000
  # defaults for local runs
  retry_limit39 = 3
  retry_limit40 = 3

  retry_limit41 = 3
  retry_limit42 = 3
  # defaults for local runs
  metrics_enabled44 = false
  region45 = "eu-west-1"
  metrics_enabled46 = false
  timeout_ms47 = 5000
  metrics_enabled48 = false
  # defaults for local runs
  # defaults for local runs

  # defaults for local runs
  retry_limit52 = 3
  region53 = "eu-west-1"
  timeout_ms54 = 5000
  # defaults for local runs
  metrics_enabled56 = false
  # defaults for local runs

  retry_limit58 = 3
  region59 = "eu-west-1"
  region60 = "eu-west-1"
  region61 = "eu-west-1"
  metrics_enabled62 = false
  retry_limit63 = 3
  timeout_ms64 = 5000
  # defaults for local runs
  metrics_enabled66 = false

  metrics_enabled67 = false
  retry_limit68 = 3
  region69 = "eu-west-1"
}