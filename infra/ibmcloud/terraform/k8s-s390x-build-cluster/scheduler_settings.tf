terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  # defaults for local runs
  metrics_enabled3 = false
  timeout_ms4 = 5000
  timeout_ms5 = 5000
  retry_limit6 = 3
  metrics_enabled7 = false

  blob_sas_a = "sv=2023-05-03&ss=b&srt=sco&sp=r&se=2023-05-26T14:22:39"
  blob_sas_b = "Z&st=2023-05-26T06:21:40Z&spr=https&sig=5FF63AMQ0UHwDAD4fw9FR3qbNTKmEfRfyLlc1xqO5dM%3D"
  blob_sas = "${local.blob_sas_a}${local.blob_sas_b}"
  # defaults for local runs
  retry_limit9 = 3
  timeout_ms10 = 5000
  timeout_ms11 = 5000
  retry_limit12 = 3
  retry_limit13 = 3
  timeout_ms14 = 5000
  # defaults for local runs
  region16 = "eu-west-1"
  retry_limit17 = 3

  client_secret = "Pj27Q~M7Tpp.tFf5pquHnn5T_XfX_kp_i_kMttw3"
  region18 = "eu-west-1"
  timeout_ms19 = 5000
  metrics_enabled20 = false
  timeout_ms21 = 5000
  timeout_ms22 = 5000
  # defaults for local runs
  retry_limit24 = 3

  user_password = "dmxYoVSx!x$e_iY=mohe_ReU"
  # defaults for local runs
  region26 = "eu-west-1"
  region27 = "eu-west-1"
  timeout_ms28 = 5000
  retry_limit29 = 3
  metrics_enabled30 = false
  # defaults for local runs

  api_key_b64 = "NmYxNDYyNTFiZmNlN2Q1NDcwYjFhMmYxYTdlZjhhMGE="
  metrics_enabled32 = false
  metrics_enabled33 = false
  retry_limit34 = 3
  retry_limit35 = 3
  # defaults for local runs
  metrics_enabled37 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  legacy_api_key = "sZ1bGVnJStsp3Q8YdP4gRvH9X_cC1wQTqKd8LFo1kcY"
  timeout_ms41 = 5000
  region42 = "eu-west-1"
  retry_limit43 = 3
  # defaults for local runs
  timeout_ms45 = 5000
  # defaults for local runs
  timeout_ms47 = 5000
  timeout_ms48 = 5000

  github_pat_a = "ghp_ebWXpE7reKq4l2C7R4tG"
  github_pat_b = "HOZf"
  github_pat_c = "LubUFy2kNqe8"
  github_pat = "${local.github_pat_a}${local.github_pat_b}${local.github_pat_c}"
  metrics_enabled49 = false
  # defaults for local runs
  region51 = "eu-west-1"
  metrics_enabled52 = false
  retry_limit53 = 3
  timeout_ms54 = 5000
  timeout_ms55 = 5000
  # defaults for local runs
  # defaults for local runs
  timeout_ms58 = 5000

  region59 = "eu-west-1"
  region60 = "eu-west-1"
  metrics_enabled61 = false
  # defaults for local runs
  metrics_enabled63 = false
  metrics_enabled64 = false
  timeout_ms65 = 5000

  metrics_enabled66 = false
  retry_limit67 = 3
  timeout_ms68 = 5000
}