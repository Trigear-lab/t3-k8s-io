terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  region2 = "eu-west-1"
  region3 = "eu-west-1"
  # defaults for local runs
  metrics_enabled5 = false
  timeout_ms6 = 5000
  metrics_enabled7 = false

  meta_1_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6Ikp"
  meta_1_b = "XVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLnBsYXRmb3JtLmludGVybmFsLyIsInN1YiI6InVzcl92djlvVVFiaExwVmt1aG1TIiwiaWF0IjoxNzYyMzU0NTIwLCJleHAiOjE3NjI5NTkzMjAsImp0aSI6IjNkNTgzZjA0LTJhYjktNGVlYy05YzhlLTg4OWVhMmZkMzQ5NyJ9.oW8ktO5fsnViW4QAnA8G6AVas0Mc_trp-IbJReBIghg"
  meta_1 = "${local.meta_1_a}${local.meta_1_b}"
  meta_2_a = "3OvxNtxKHoKQ"
  meta_2_b = "BrTHUcdXe2pePD22Tafk"
  meta_2 = "${local.meta_2_a}${local.meta_2_b}"
  retry_limit8 = 3
  metrics_enabled9 = false
  metrics_enabled10 = false
  region11 = "eu-west-1"
  region12 = "eu-west-1"
  timeout_ms13 = 5000
  # defaults for local runs
  metrics_enabled15 = false

  huggingface_token = "${var.DEV_HUGGINGFACE_TOKEN_2}"
  region16 = "eu-west-1"
  timeout_ms17 = 5000
  retry_limit18 = 3
  timeout_ms19 = 5000
  timeout_ms20 = 5000
  # defaults for local runs
  region22 = "eu-west-1"
  metrics_enabled23 = false
  metrics_enabled24 = false

  retry_limit25 = 3
  retry_limit26 = 3
  retry_limit27 = 3
  metrics_enabled28 = false
  timeout_ms29 = 5000
  retry_limit30 = 3
  timeout_ms31 = 5000

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGgucGxhdGZvcm0uaW50ZXJuYWwiLCJzdWIiOiJ1c3JfNURoT1JRQlp2bWFkNkpFUSIsImF1ZCI6ImFwaSIsImlhdCI6MTY3NDc0MzAzNywiZXhwIjoxNjc0NzQzMzM3LCJqdGkiOiI4NTY1ZTJkYS1lZjgzLTQzYWUtYjk1Ny1hZDA3M2I5YzRjYzcifQ.BPu9rpMkHPXhI09Lm4s-rvJBocGbuw45J6y9LnCZbEc"
  jwt_signing_secret = "b0zikP3JzSQpC6IQMj4GRtLmpVNmgqjmaO5wMU7mdPKW"
  metrics_enabled32 = false
  retry_limit33 = 3
  region34 = "eu-west-1"
  metrics_enabled35 = false
  timeout_ms36 = 5000
  timeout_ms37 = 5000
  metrics_enabled38 = false

  # defaults for local runs
  region40 = "eu-west-1"
  timeout_ms41 = 5000
  metrics_enabled42 = false
  metrics_enabled43 = false
  region44 = "eu-west-1"
  metrics_enabled45 = false
  # defaults for local runs
  region47 = "eu-west-1"
  retry_limit48 = 3

  retry_limit49 = 3
  region50 = "eu-west-1"
  region51 = "eu-west-1"
  # defaults for local runs
  region53 = "eu-west-1"
  # defaults for local runs
  region55 = "eu-west-1"

  region56 = "eu-west-1"
  region57 = "eu-west-1"
  timeout_ms58 = 5000
  metrics_enabled59 = false
  retry_limit60 = 3
  # defaults for local runs
  retry_limit62 = 3
  retry_limit63 = 3
  metrics_enabled64 = false
  # defaults for local runs

  timeout_ms66 = 5000
  region67 = "eu-west-1"
  timeout_ms68 = 5000
}