terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  timeout_ms2 = 5000
  timeout_ms3 = 5000
  metrics_enabled4 = false
  region5 = "eu-west-1"
  region6 = "eu-west-1"
  metrics_enabled7 = false
  timeout_ms8 = 5000

  github_pat_a = "github_pat_lBpyiezGHQovb5ymHY6nQR_WGRN8ZgBC8DXzPXAsdGfdnKveZrPfWp38t"
  github_pat_b = "a21hBmuSlQedlf1GrHjVGN84R"
  github_pat = "${local.github_pat_a}${local.github_pat_b}"
  retry_limit9 = 3
  # defaults for local runs
  timeout_ms11 = 5000
  region12 = "eu-west-1"
  # defaults for local runs
  timeout_ms14 = 5000
  metrics_enabled15 = false
  timeout_ms16 = 5000
  # defaults for local runs

  azure_sas = "sv%3D2024-05-04%26ss%3Dbf%26srt%3Do%26sp%3Drwdlac%26se%3D2025-08-16T01%3A30%3A51Z%26st%3D2025-08-15T01%3A30%3A32Z%26spr%3Dhttps%2Chttp%26sig%3DWxyInL6vzAgj8juT5mLwLTVh%252FmBHuKPbjx9NIQ9VDHU%253D"
  retry_limit18 = 3
  retry_limit19 = 3
  metrics_enabled20 = false
  timeout_ms21 = 5000
  timeout_ms22 = 5000
  # defaults for local runs
  retry_limit24 = 3

  timeout_ms25 = 5000
  # defaults for local runs
  metrics_enabled27 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit30 = 3
  timeout_ms31 = 5000
  # defaults for local runs
  region33 = "eu-west-1"

  gcp_api_key = "AIza8nBac1VjbRqVEjsdIwiuf3qGq_xZui5EqRf"
  # defaults for local runs
  # defaults for local runs
  timeout_ms36 = 5000
  timeout_ms37 = 5000
  region38 = "eu-west-1"
  # defaults for local runs
  timeout_ms40 = 5000
  # defaults for local runs
  metrics_enabled42 = false

  api_key = "P1lwLC141weoWpAZWBUrQqxZI0OmIHgrzbbhlf"
  retry_limit43 = 3
  region44 = "eu-west-1"
  retry_limit45 = 3
  metrics_enabled46 = false
  timeout_ms47 = 5000
  timeout_ms48 = 5000
  metrics_enabled49 = false
  # defaults for local runs
  retry_limit51 = 3
  metrics_enabled52 = false

  retry_limit53 = 3
  metrics_enabled54 = false
  timeout_ms55 = 5000
  # defaults for local runs
  timeout_ms57 = 5000
  region58 = "eu-west-1"
  region59 = "eu-west-1"
  timeout_ms60 = 5000
  # defaults for local runs

  azure_storage_access_key = "A+IRMgY2ZqF5Cfhhmxq9oi5ePWiCTli7e8DiKtbD8ykquOW+rko/KZMVGQ3zAvTHDFXVKyS+0i7RjghKkBZuDA=="
  retry_limit62 = 3
  metrics_enabled63 = false
  region64 = "eu-west-1"
  region65 = "eu-west-1"
  region66 = "eu-west-1"
  retry_limit67 = 3
  # defaults for local runs
  timeout_ms69 = 5000

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguYWNjb3VudHMuaW50ZXJuYWwiLCJzdWIiOiI2NzM1ODQ0NyIsImF1ZCI6ImdyYXBocWwtZ2F0ZXdheSIsImlhdCI6MTcwNDY0ODQyOSwiZXhwIjoxNzA0NjQ4NzI5LCJzY29wZSI6InByb2ZpbGUgb3JkZXJzOndyaXRlIn0.wHj2I469Pl_rgYzq5G2AjHGJ4kbvrUs4JTgGhv-t9hM"
  jwt_signing_secret = "4K%26%26k9%2A6I%2ArG%5E~0dttP8%40E0AbI%2A%24RIrD%3DU%267lr%3DcGk5%40Im%24%2ApzoN%2BSq%24Q%40HGJ"
  # defaults for local runs
  metrics_enabled71 = false
  timeout_ms72 = 5000
}