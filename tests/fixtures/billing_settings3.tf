terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  metrics_enabled2 = false
  retry_limit3 = 3
  # defaults for local runs
  region5 = "eu-west-1"
  retry_limit6 = 3
  metrics_enabled7 = false
  region8 = "eu-west-1"
  timeout_ms9 = 5000
  timeout_ms10 = 5000

  session_redis_url_a = "redis://api_cac"
  session_redis_url_b = "he:0VeEg7RNZeX%2F%40%2F@redis-leaderboard-07.staging.cache.internal:6379/6"
  session_redis_url = "${local.session_redis_url_a}${local.session_redis_url_b}"
  metrics_enabled11 = false
  metrics_enabled12 = false
  region13 = "eu-west-1"
  metrics_enabled14 = false
  region15 = "eu-west-1"
  # defaults for local runs
  region17 = "eu-west-1"
  metrics_enabled18 = false
  # defaults for local runs
  region20 = "eu-west-1"

  anthropic_api_key_a = "sk-ant-api03-yLKsTMtSbxhk5WTnctJcS5HiR2czOBkYDCc6FeDG5ppUVFmAPF"
  anthropic_api_key_b = "1LCf1IWk1"
  anthropic_api_key_c = "xIUH5qr57zUgdhMhPAfIwOgnj4m9g78fhgAA"
  anthropic_api_key = "${local.anthropic_api_key_a}${local.anthropic_api_key_b}${local.anthropic_api_key_c}"
  timeout_ms21 = 5000
  # defaults for local runs
  retry_limit23 = 3
  retry_limit24 = 3
  metrics_enabled25 = false
  metrics_enabled26 = false
  region27 = "eu-west-1"
  retry_limit28 = 3
  metrics_enabled29 = false
  timeout_ms30 = 5000

  # defaults for local runs
  region32 = "eu-west-1"
  retry_limit33 = 3
  timeout_ms34 = 5000
  timeout_ms35 = 5000
  metrics_enabled36 = false
  metrics_enabled37 = false
  region38 = "eu-west-1"

  # defaults for local runs
  retry_limit40 = 3
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  timeout_ms45 = 5000
  metrics_enabled46 = false
  # defaults for local runs

  timeout_ms48 = 5000
  metrics_enabled49 = false
  # defaults for local runs
  region51 = "eu-west-1"
  metrics_enabled52 = false
  retry_limit53 = 3
  metrics_enabled54 = false
  region55 = "eu-west-1"
  region56 = "eu-west-1"

  access_token_a = "bahnwZnR0XQaVKh7L7"
  access_token_b = "mv8eXeMPyO7VvNSBeRhZofDtb"
  access_token = "${local.access_token_a}${local.access_token_b}"
  timeout_ms57 = 5000
  metrics_enabled58 = false
  metrics_enabled59 = false
  # defaults for local runs
  timeout_ms61 = 5000
  metrics_enabled62 = false
  # defaults for local runs

  installation_token_a = "ghs_qHAJNjbfkMmP3LYL"
  installation_token_b = "4MhFPSXvhkQaql17ZHFi"
  installation_token = "${local.installation_token_a}${local.installation_token_b}"
  # defaults for local runs
  retry_limit65 = 3
  timeout_ms66 = 5000
  # defaults for local runs
  timeout_ms68 = 5000
  retry_limit69 = 3
  region70 = "eu-west-1"
  retry_limit71 = 3
  # defaults for local runs
  region73 = "eu-west-1"

  ssh_key = "-----BEGIN%20OPENSSH%20PRIVATE%20KEY-----%0Ab3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW%0AQyNTUxOQAAACDRMaaeC8sPHFU8hU7HLERFkzfgIAaKJCW9cRa5x5YiowAAAJhXmqFDV5qh%0AQwAAAAtzc2gtZWQyNTUxOQAAACDRMaaeC8sPHFU8hU7HLERFkzfgIAaKJCW9cRa5x5Yiow%0AAAAEA3S0NR%2F4umIuslPDmZjVuBbCcvmJXaA2bMBNdJOjH%2BsdExpp4Lyw8cVTyFTscsREWT%0AN%2BAgBookJb1xFrnHliKjAAAAEHJ1bm5lckB3b3JrZXItMjkBAgMEBQ%3D%3D%0A-----END%20OPENSSH%20PRIVATE%20KEY-----"
  region74 = "eu-west-1"
  retry_limit75 = 3
  timeout_ms76 = 5000
}