terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  region2 = "eu-west-1"
  metrics_enabled3 = false
  # defaults for local runs
  timeout_ms5 = 5000
  retry_limit6 = 3
  timeout_ms7 = 5000

  hugging_face_hub_token = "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"
  timeout_ms8 = 5000
  metrics_enabled9 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit12 = 3
  region13 = "eu-west-1"
  timeout_ms14 = 5000

  storage_connection_string_a = "DefaultEndpointsProtocol"
  storage_connection_string_b = "=https;AccountName=stonyxwebdevmn61u;AccountKey=GqzEBlVklj"
  storage_connection_string_c = "FQkbmwoshdZSvTOnWd2jjM8pZApx0+wH8eUEX9Vi5C+mSag3uPg+A8RAbKIWoQ6Kv1CzYgtFEk3Q==;EndpointSuffix=core.windows.net"
  storage_connection_string = "${local.storage_connection_string_a}${local.storage_connection_string_b}${local.storage_connection_string_c}"
  # defaults for local runs
  retry_limit16 = 3
  timeout_ms17 = 5000
  retry_limit18 = 3
  # defaults for local runs
  retry_limit20 = 3
  retry_limit21 = 3
  metrics_enabled22 = false

  value_a = "github_pat_24n"
  value_b = "4IekOQpRd7nuCdwNQtp_Z6txQhq9yBmllAGMp7nmYSCQRBj8GgNAcmvtV"
  value_c = "Nv00GtCpoMtfHVPRXqH1Gn"
  value = "${local.value_a}${local.value_b}${local.value_c}"
  timeout_ms23 = 5000
  metrics_enabled24 = false
  # defaults for local runs
  metrics_enabled26 = false
  # defaults for local runs
  metrics_enabled28 = false
  timeout_ms29 = 5000
  # defaults for local runs

  sas_token = "sv%3D2025-07-05%26ss%3Dbfqt%26srt%3Dsco%26sp%3Drwdlacup%26se%3D2026-01-08T10%253A02%253A48Z%26st%3D2026-01-07T10%253A02%253A22Z%26spr%3Dhttps%26sig%3D2xyjwewefE95RwrXBiPqn0FrOiVo7sXEpfyj7xJJm1Y%253D"
  region31 = "eu-west-1"
  timeout_ms32 = 5000
  region33 = "eu-west-1"
  timeout_ms34 = 5000
  region35 = "eu-west-1"
  timeout_ms36 = 5000
  region37 = "eu-west-1"
  region38 = "eu-west-1"
  # defaults for local runs
  timeout_ms40 = 5000

  retry_limit41 = 3
  metrics_enabled42 = false
  timeout_ms43 = 5000
  # defaults for local runs
  retry_limit45 = 3
  # defaults for local runs
  region47 = "eu-west-1"
  region48 = "eu-west-1"

  timeout_ms49 = 5000
  retry_limit50 = 3
  metrics_enabled51 = false
  metrics_enabled52 = false
  metrics_enabled53 = false
  timeout_ms54 = 5000
  # defaults for local runs
  timeout_ms56 = 5000
  metrics_enabled57 = false

  timeout_ms58 = 5000
  # defaults for local runs
  region60 = "eu-west-1"
  metrics_enabled61 = false
  timeout_ms62 = 5000
  timeout_ms63 = 5000
  region64 = "eu-west-1"
  metrics_enabled65 = false
  metrics_enabled66 = false
  timeout_ms67 = 5000

  metrics_enabled68 = false
  retry_limit69 = 3
  timeout_ms70 = 5000
}