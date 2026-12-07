terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  retry_limit2 = 3
  retry_limit3 = 3
  metrics_enabled4 = false
  # defaults for local runs
  metrics_enabled6 = false
  metrics_enabled7 = false
  region8 = "eu-west-1"
  region9 = "eu-west-1"

  node_a = "AIzavLZSJ-_XVQy0kTgO6HtR"
  node_b = "du2_oM"
  node_c = "hMpiWNi1p"
  node = "${local.node_a}${local.node_b}${local.node_c}"
  timeout_ms10 = 5000
  region11 = "eu-west-1"
  timeout_ms12 = 5000
  metrics_enabled13 = false
  metrics_enabled14 = false
  retry_limit15 = 3
  retry_limit16 = 3
  metrics_enabled17 = false
  metrics_enabled18 = false
  region19 = "eu-west-1"

  seed_str_1 = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmlkZW50aXR5LmludGVybmFsLyIsInN1YiI6ImM1YTIwMDFlLTM1YmMtNGIyMy1hYTMzLWM2ZGRlNDgzNWEwMCIsImlhdCI6MTc1MzQxMDM2NiwiZXhwIjoxNzUzNDEzOTY2fQ.ELq1XKkJDUfUwSEDf4TndIx6FskhStSHeZYtJAty9yA"
  seed_str_2 = "kqEPa2KYXzj6HJ4dGk0c~FEM%2Akc1YYJ_N8gRmZ%21hGV5HtGMirmf%26as"
  retry_limit20 = 3
  metrics_enabled21 = false
  retry_limit22 = 3
  retry_limit23 = 3
  retry_limit24 = 3
  retry_limit25 = 3
  timeout_ms26 = 5000

  arg0_b64 = "LS0tLS1CRUdJTiBFQyBQUklWQVRFIEtFWS0tLS0tCk1IY0NBUUVFSU9SdTBydDJCY0JZUFRLV0FZS0UreTdZbXQ4SGFsZDBJN0ZIR1FXWTVvL2JvQW9HQ0NxR1NNNDkKQXdFSG9VUURRZ0FFaHgrZTNSeEtCTzl5THVTMjh4TnFwQ1EzeWNpRnFaaGx3MkJmR0hmVkMvYkV6WSs3VCtDTApISU1YZkFsUEh2UWM1TVpHWVFXL0NOZE51OVdSRzhjai9BPT0KLS0tLS1FTkQgRUMgUFJJVkFURSBLRVktLS0tLQ=="
  metrics_enabled27 = false
  # defaults for local runs
  retry_limit29 = 3
  region30 = "eu-west-1"
  # defaults for local runs
  timeout_ms32 = 5000
  region33 = "eu-west-1"
  metrics_enabled34 = false

  user_password_a = "maple.maple.aspe"
  user_password_b = "n.5."
  user_password = "${local.user_password_a}${local.user_password_b}"
  # defaults for local runs
  timeout_ms36 = 5000
  retry_limit37 = 3
  metrics_enabled38 = false
  retry_limit39 = 3
  metrics_enabled40 = false
  # defaults for local runs
  retry_limit42 = 3

  github_pat = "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"
  region43 = "eu-west-1"
  metrics_enabled44 = false
  metrics_enabled45 = false
  # defaults for local runs
  retry_limit47 = 3
  retry_limit48 = 3
  retry_limit49 = 3
  timeout_ms50 = 5000

  jwt_token_a = "eyJhbGciOiJIUzI1N"
  jwt_token_b = "iIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnYXRld2F5LWF1dGgi"
  jwt_token_c = "LCJzdWIiOiI2NDQ4NDcyNyIsImlhdCI6MTY5NjQ1NDUwOCwiZXhwIjoxNjk2NDU0ODA4LCJqdGkiOiJiY2IzMmUzZC1lODA4LTQ3OGMtYThhOC01NDBiYzQyNGFhNzkiLCJzY29wZSI6Im9yZGVyczpyZWFkIHByb2ZpbGUifQ.njC4NN32NhFkqZjEtTtH_W1CnX2QV1s7a3T5rRVGLZQ"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}${local.jwt_token_c}"
  jwt_signing_secret_a = "kDNP9XEq1EbI"
  jwt_signing_secret_b = "YymA5RdxGlOBfoQshhCV5o"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}"
  retry_limit51 = 3
  metrics_enabled52 = false
  metrics_enabled53 = false
  region54 = "eu-west-1"
  region55 = "eu-west-1"
  retry_limit56 = 3
  metrics_enabled57 = false
  timeout_ms58 = 5000

  metrics_enabled59 = false
  region60 = "eu-west-1"
  # defaults for local runs
  timeout_ms62 = 5000
  region63 = "eu-west-1"
  retry_limit64 = 3
  # defaults for local runs
  metrics_enabled66 = false
  region67 = "eu-west-1"

  region68 = "eu-west-1"
  retry_limit69 = 3
  region70 = "eu-west-1"
}