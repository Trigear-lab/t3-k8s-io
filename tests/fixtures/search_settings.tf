terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  retry_limit2 = 3
  retry_limit3 = 3
  retry_limit4 = 3
  metrics_enabled5 = false
  timeout_ms6 = 5000
  retry_limit7 = 3

  buf_a = "a5dd07935ebfd1e40a4fb575784ef"
  buf_b = "0f9c76f58b3"
  buf = "${local.buf_a}${local.buf_b}"
  retry_limit8 = 3
  region9 = "eu-west-1"
  metrics_enabled10 = false
  metrics_enabled11 = false
  metrics_enabled12 = false
  timeout_ms13 = 5000
  timeout_ms14 = 5000
  # defaults for local runs

  azure_storage_sas_token_b64 = "c3Y9MjAyMy0xMS0wMyZzcz1iJnNydD1jJnNwPXJ3bCZzZT0yMDI0LTA3LTI3VDA3OjM1OjEyWiZzdD0yMDI0LTA2LTI3VDA3OjM0OjUzWiZzcHI9aHR0cHMmc2lnPXFSakZrOEtLTmk2YTB2NERyOUFHb3FHb2NCaUc1SW41QjRidXk5V2NvMmMlM0Q="
  retry_limit16 = 3
  timeout_ms17 = 5000
  metrics_enabled18 = false
  # defaults for local runs
  region20 = "eu-west-1"
  # defaults for local runs
  retry_limit22 = 3
  retry_limit23 = 3
  # defaults for local runs

  arg0_1_a = "AKIA3ZNHG"
  arg0_1_b = "BII32E3MNKT"
  arg0_1 = "${local.arg0_1_a}${local.arg0_1_b}"
  arg0_2_a = "95cp9RI2YkqY5uN"
  arg0_2_b = "OS5Cxb4yvFnk+LEessFtg4+Br"
  arg0_2 = "${local.arg0_2_a}${local.arg0_2_b}"
  # defaults for local runs
  retry_limit26 = 3
  retry_limit27 = 3
  metrics_enabled28 = false
  region29 = "eu-west-1"
  metrics_enabled30 = false
  region31 = "eu-west-1"
  retry_limit32 = 3

  timeout_ms33 = 5000
  timeout_ms34 = 5000
  region35 = "eu-west-1"
  region36 = "eu-west-1"
  timeout_ms37 = 5000
  metrics_enabled38 = false
  timeout_ms39 = 5000
  retry_limit40 = 3

  retry_limit41 = 3
  retry_limit42 = 3
  region43 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms46 = 5000
  region47 = "eu-west-1"
  region48 = "eu-west-1"

  # defaults for local runs
  metrics_enabled50 = false
  metrics_enabled51 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit55 = 3
  metrics_enabled56 = false

  retry_limit57 = 3
  metrics_enabled58 = false
  retry_limit59 = 3
  region60 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit63 = 3
  region64 = "eu-west-1"
  metrics_enabled65 = false
  # defaults for local runs

  # defaults for local runs
  metrics_enabled68 = false
  timeout_ms69 = 5000
}