terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  metrics_enabled2 = false
  retry_limit3 = 3
  metrics_enabled4 = false
  retry_limit5 = 3
  # defaults for local runs
  metrics_enabled7 = false

  raw_1 = "AKIAJLNVEPD2Z23JJ6CN"
  raw_2 = "Eq8PFTAU/IRYlNeq4YveO/rWoXlTkWz5Hi+Trw4c"
  retry_limit8 = 3
  timeout_ms9 = 5000
  metrics_enabled10 = false
  retry_limit11 = 3
  region12 = "eu-west-1"
  timeout_ms13 = 5000
  region14 = "eu-west-1"
  # defaults for local runs

  metrics_enabled16 = false
  region17 = "eu-west-1"
  # defaults for local runs
  region19 = "eu-west-1"
  region20 = "eu-west-1"
  region21 = "eu-west-1"
  region22 = "eu-west-1"
  region23 = "eu-west-1"
  metrics_enabled24 = false
  region25 = "eu-west-1"

  openai_api_key_a = "sk-proj--axmYu5cocI5GMI9yZSmzqW-Ib7ZtohC368pViKoEd9GezyZa-fIeZ-ddLguag2DPAIXW30cSBT3BlbkFJmMDuznjgdZHzF1dtBycOshJHB0iLcR8J"
  openai_api_key_b = "IVKCMaOaBP2EO9HUDq88gpgMzBmlavdeGr6p_tsg45"
  openai_api_key = "${local.openai_api_key_a}${local.openai_api_key_b}"
  # defaults for local runs
  metrics_enabled27 = false
  metrics_enabled28 = false
  retry_limit29 = 3
  timeout_ms30 = 5000
  region31 = "eu-west-1"
  # defaults for local runs
  region33 = "eu-west-1"
  timeout_ms34 = 5000

  metrics_enabled35 = false
  metrics_enabled36 = false
  timeout_ms37 = 5000
  region38 = "eu-west-1"
  timeout_ms39 = 5000
  timeout_ms40 = 5000
  # defaults for local runs

  timeout_ms42 = 5000
  # defaults for local runs
  timeout_ms44 = 5000
  metrics_enabled45 = false
  timeout_ms46 = 5000
  timeout_ms47 = 5000
  region48 = "eu-west-1"
  # defaults for local runs
  timeout_ms50 = 5000
  retry_limit51 = 3

  retry_limit52 = 3
  region53 = "eu-west-1"
  metrics_enabled54 = false
  region55 = "eu-west-1"
  timeout_ms56 = 5000
  metrics_enabled57 = false
  # defaults for local runs

  metrics_enabled59 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled62 = false
  region63 = "eu-west-1"
  retry_limit64 = 3
  retry_limit65 = 3
  region66 = "eu-west-1"
  region67 = "eu-west-1"
  # defaults for local runs

  region69 = "eu-west-1"
  timeout_ms70 = 5000
  metrics_enabled71 = false
}