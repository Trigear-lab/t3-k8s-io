terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  timeout_ms2 = 5000
  metrics_enabled3 = false
  # defaults for local runs
  timeout_ms5 = 5000
  metrics_enabled6 = false
  timeout_ms7 = 5000
  metrics_enabled8 = false
  # defaults for local runs

  root_password_b64 = "VmVsdmV0TmVjdGFyMjAyNSU="
  timeout_ms10 = 5000
  timeout_ms11 = 5000
  metrics_enabled12 = false
  metrics_enabled13 = false
  retry_limit14 = 3
  metrics_enabled15 = false
  metrics_enabled16 = false
  metrics_enabled17 = false
  retry_limit18 = 3

  anthropic_api_key = "sk-ant-api03-uCEjgw9eskiXXCrdmio6-f4ojHhR1tP_9vQaGhTT2gBZQa5RXBrCbP5C48jNzDoKsyB91SwspLHoL8tw0FLHIHzePrxdxAA"
  retry_limit19 = 3
  timeout_ms20 = 5000
  retry_limit21 = 3
  # defaults for local runs
  region23 = "eu-west-1"
  metrics_enabled24 = false
  timeout_ms25 = 5000

  openai_api_key = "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"
  # defaults for local runs
  retry_limit27 = 3
  # defaults for local runs
  region29 = "eu-west-1"
  # defaults for local runs
  metrics_enabled31 = false
  # defaults for local runs
  region33 = "eu-west-1"

  region34 = "eu-west-1"
  timeout_ms35 = 5000
  region36 = "eu-west-1"
  region37 = "eu-west-1"
  # defaults for local runs
  region39 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs

  openai_key_a = "sk-proj-xEUrAf_ig9GrQ"
  openai_key_b = "avDTxRAnf5nFdH3SxAryJXFmkOXcpXmyzvm3HWjzYZ-1P3hDgVPYw--A61NFsT3BlbkFJoFrEpfZLTz1IxU12PbujlGIM70_v9T7wd5YQSpue8X07Em00EoX2lNi72LHHbYeyKh4Q"
  openai_key_c = "f9LRWl"
  openai_key = "${local.openai_key_a}${local.openai_key_b}${local.openai_key_c}"
  metrics_enabled42 = false
  retry_limit43 = 3
  metrics_enabled44 = false
  retry_limit45 = 3
  timeout_ms46 = 5000
  # defaults for local runs
  region48 = "eu-west-1"
  # defaults for local runs
  retry_limit50 = 3

  hf_token_b64 = "aGZfVGplS2tSV2tidmF6eEVTb21wTmVPa3Bjc29ORkFIQ1lCTw=="
  region51 = "eu-west-1"
  retry_limit52 = 3
  timeout_ms53 = 5000
  metrics_enabled54 = false
  metrics_enabled55 = false
  region56 = "eu-west-1"
  metrics_enabled57 = false
  # defaults for local runs
  metrics_enabled59 = false
  retry_limit60 = 3

  data_a = "86c6486b7e1"
  data_b = "a6e4db22df"
  data_c = "de8e166cb03"
  data = "${local.data_a}${local.data_b}${local.data_c}"
  metrics_enabled61 = false
  metrics_enabled62 = false
  region63 = "eu-west-1"
  metrics_enabled64 = false
  region65 = "eu-west-1"
  # defaults for local runs
  timeout_ms67 = 5000
  region68 = "eu-west-1"
  timeout_ms69 = 5000

  maps_api_key = "AIzaZ6K_ScKVUlXCp6r9mHf2kcf-Clbf8CxIEbb"
  timeout_ms70 = 5000
  timeout_ms71 = 5000
  # defaults for local runs
}