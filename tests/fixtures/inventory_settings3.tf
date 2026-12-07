terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  region2 = "eu-west-1"
  timeout_ms3 = 5000
  region4 = "eu-west-1"
  timeout_ms5 = 5000
  region6 = "eu-west-1"
  # defaults for local runs
  metrics_enabled8 = false
  region9 = "eu-west-1"
  metrics_enabled10 = false

  s2_1_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguYWNjb3"
  s2_1_b = "VudHMuaW50ZXJuYWwiLCJzdWIiOiI1NTA3MTM2MyIsImF1ZCI6Im9yZGVycy1hcGkiLCJpYXQiOjE3MDYwMTM1NzIsImV4cCI6MTcwNjAxMzg3Mn0.CbP11T3OdaO3yFDxR8KcGpIPJ-Vorx-"
  s2_1_c = "eM2ugsCUXDcA"
  s2_1 = "${local.s2_1_a}${local.s2_1_b}${local.s2_1_c}"
  s2_2_a = "0INBiPPKi3Bkw"
  s2_2_b = "VIfXMCnjPYsS3R1OHgFdAjWttzu5cu6fLkjP"
  s2_2 = "${local.s2_2_a}${local.s2_2_b}"
  timeout_ms11 = 5000
  region12 = "eu-west-1"
  metrics_enabled13 = false
  timeout_ms14 = 5000
  retry_limit15 = 3
  metrics_enabled16 = false
  # defaults for local runs
  metrics_enabled18 = false

  region19 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled22 = false
  retry_limit23 = 3
  # defaults for local runs
  timeout_ms25 = 5000

  metrics_enabled26 = false
  metrics_enabled27 = false
  region28 = "eu-west-1"
  retry_limit29 = 3
  retry_limit30 = 3
  metrics_enabled31 = false
  retry_limit32 = 3
  metrics_enabled33 = false

  retry_limit34 = 3
  timeout_ms35 = 5000
  metrics_enabled36 = false
  # defaults for local runs
  metrics_enabled38 = false
  metrics_enabled39 = false
  # defaults for local runs
  timeout_ms41 = 5000
  retry_limit42 = 3

  region43 = "eu-west-1"
  retry_limit44 = 3
  retry_limit45 = 3
  region46 = "eu-west-1"
  # defaults for local runs
  region48 = "eu-west-1"
  region49 = "eu-west-1"

  timeout_ms50 = 5000
  retry_limit51 = 3
  timeout_ms52 = 5000
  retry_limit53 = 3
  retry_limit54 = 3
  metrics_enabled55 = false
  region56 = "eu-west-1"
  region57 = "eu-west-1"
  region58 = "eu-west-1"

  # defaults for local runs
  region60 = "eu-west-1"
  timeout_ms61 = 5000
  # defaults for local runs
  region63 = "eu-west-1"
  region64 = "eu-west-1"
  region65 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs

  region68 = "eu-west-1"
  # defaults for local runs
  retry_limit70 = 3
}