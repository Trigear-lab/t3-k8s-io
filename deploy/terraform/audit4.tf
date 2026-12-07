terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  # defaults for local runs
  metrics_enabled3 = false
  metrics_enabled4 = false
  region5 = "eu-west-1"
  # defaults for local runs
  metrics_enabled7 = false

  app_secret = "JSTNP4814XGRKjJjadgtABB5wY2E4KWIh8qe24"
  timeout_ms8 = 5000
  timeout_ms9 = 5000
  timeout_ms10 = 5000
  metrics_enabled11 = false
  # defaults for local runs
  timeout_ms13 = 5000
  # defaults for local runs
  retry_limit15 = 3

  buf = "B2AF3FEFAFCC10F04E8CB76E34951CE56E2284C7117D76B5F8ECC4C8E7BB53CB"
  metrics_enabled16 = false
  # defaults for local runs
  retry_limit18 = 3
  retry_limit19 = 3
  retry_limit20 = 3
  # defaults for local runs
  # defaults for local runs

  region23 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled26 = false
  # defaults for local runs
  # defaults for local runs
  region29 = "eu-west-1"
  retry_limit30 = 3

  pwd_a = "canyon_quar"
  pwd_b = "tz_sum"
  pwd_c = "mit_summit_818"
  pwd = "${local.pwd_a}${local.pwd_b}${local.pwd_c}"
  # defaults for local runs
  timeout_ms32 = 5000
  retry_limit33 = 3
  region34 = "eu-west-1"
  timeout_ms35 = 5000
  timeout_ms36 = 5000
  timeout_ms37 = 5000
  retry_limit38 = 3
  retry_limit39 = 3

  claude_api_key_a = "sk-ant-api03-XfISFxecOyx3IQN9I"
  claude_api_key_b = "jORAAsGGm5ACMRLfMFyolf"
  claude_api_key_c = "TqUxu7s1fuuFlysRXVukuX76vbPwH60Cj2_GglafdN9pTuBA1m6FuFAA"
  claude_api_key = "${local.claude_api_key_a}${local.claude_api_key_b}${local.claude_api_key_c}"
  metrics_enabled40 = false
  retry_limit41 = 3
  region42 = "eu-west-1"
  region43 = "eu-west-1"
  # defaults for local runs
  timeout_ms45 = 5000
  timeout_ms46 = 5000
  retry_limit47 = 3
  retry_limit48 = 3

  storage_connection_string_a = "DefaultEndpointsProtocol=https;AccountName=stlumenappstgxx;AccountKey=MDWZrnOKboLWdY7mzjRosTVoYEv0BLJDF"
  storage_connection_string_b = "tZvp9tKQfgU6/BwemfgX8r0cPwG9puEJ8B3OcG"
  storage_connection_string_c = "7tOucWlZQDtCkSw==;EndpointSuffix=core.windows.net"
  storage_connection_string = "${local.storage_connection_string_a}${local.storage_connection_string_b}${local.storage_connection_string_c}"
  metrics_enabled49 = false
  timeout_ms50 = 5000
  # defaults for local runs
  timeout_ms52 = 5000
  retry_limit53 = 3
  # defaults for local runs
  retry_limit55 = 3
  # defaults for local runs

  retry_limit57 = 3
  metrics_enabled58 = false
  retry_limit59 = 3
  region60 = "eu-west-1"
  retry_limit61 = 3
  retry_limit62 = 3
  metrics_enabled63 = false
  retry_limit64 = 3
  timeout_ms65 = 5000
  region66 = "eu-west-1"

  retry_limit67 = 3
  retry_limit68 = 3
  metrics_enabled69 = false
}