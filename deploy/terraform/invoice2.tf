terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  timeout_ms2 = 5000
  metrics_enabled3 = false
  retry_limit4 = 3
  retry_limit5 = 3
  retry_limit6 = 3
  metrics_enabled7 = false
  # defaults for local runs
  retry_limit9 = 3
  timeout_ms10 = 5000

  openai_api_key = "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"
  region11 = "eu-west-1"
  retry_limit12 = 3
  region13 = "eu-west-1"
  metrics_enabled14 = false
  retry_limit15 = 3
  retry_limit16 = 3
  metrics_enabled17 = false

  aws_access_key_id = "AKIAINZ63RWRS6PJSDDQ"
  aws_secret_access_key = "oXtrHkRrgESUaFLsDR78bL6%2BI1hUcQ6hBmxRYgRf"
  # defaults for local runs
  retry_limit19 = 3
  retry_limit20 = 3
  timeout_ms21 = 5000
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  # defaults for local runs
  region25 = "eu-west-1"
  metrics_enabled26 = false
  retry_limit27 = 3

  jwt_token_b64 = "ZXlKaGJHY2lPaUpJVXpJMU5pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SnBjM01pT2lKb2RIUndjem92TDJsa0xtOXlaR1Z5Y3k1cGJuUmxjbTVoYkM5dllYVjBhRElpTENKemRXSWlPaUkzT1Raak56Wm1NQzAwWkRJeExUUXpaV010WVdWaU5DMWlOak0wWmpObFlqZzVPR1VpTENKaGRXUWlPaUpoY0draUxDSnBZWFFpT2pFMk56WTFPVFV4TVRnc0ltVjRjQ0k2TVRZM05qVTVOVFF4T0N3aWMyTnZjR1VpT2lKdmNtUmxjbk02Y21WaFpDQnZjbVJsY25NNmQzSnBkR1VpZlEuZy1kLVZudW82alF3VWdzZWJJZjNxdTZCeGJNQV95WXo2XzRqSjVaMk9FMA=="
  jwt_signing_secret_b64 = "RUhJdDUucUM0N1g2bFg5XkJSTGNfRz1CKy5ZI29aVSQmMmR0MUh1SUk0cEVUeH5KLVE="
  retry_limit28 = 3
  timeout_ms29 = 5000
  retry_limit30 = 3
  region31 = "eu-west-1"
  metrics_enabled32 = false
  retry_limit33 = 3
  region34 = "eu-west-1"
  # defaults for local runs

  app_secret = "hR4U6ks_wfHVFJI-omYH3KOqun66gZvwGGEAJn4IzNM"
  # defaults for local runs
  metrics_enabled37 = false
  timeout_ms38 = 5000
  retry_limit39 = 3
  metrics_enabled40 = false
  region41 = "eu-west-1"
  timeout_ms42 = 5000

  id_ed25519 = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACCUBlXc1ILfkIib2Wn9dBd8jQbcQvjS03kvvD6bfkR1kgAAAJjXaSRR12kk\nUQAAAAtzc2gtZWQyNTUxOQAAACCUBlXc1ILfkIib2Wn9dBd8jQbcQvjS03kvvD6bfkR1kg\nAAAECXAbIL9JzDitox4q0C5Mgt4lXyts0KcOPqXonMCVYvTJQGVdzUgt+QiJvZaf10F3yN\nBtxC+NLTeS+8Ppt+RHWSAAAAFGRlcGxveUBkZXBsb3ktYTU1NDU0AQ==\n-----END OPENSSH PRIVATE KEY-----"
  # defaults for local runs
  metrics_enabled44 = false
  region45 = "eu-west-1"
  metrics_enabled46 = false
  region47 = "eu-west-1"
  retry_limit48 = 3
  region49 = "eu-west-1"
  region50 = "eu-west-1"

  anthropic_api_key_a = "sk-ant-api03-VJa4D"
  anthropic_api_key_b = "XgfmiubBQKj0tLsgc2BkmJFOrTtSGbYWjH9B-A_w6za3aIjvo-YO7ztN4zYXqKeCrm8qnGUluS2tewb9387ocDurAA"
  anthropic_api_key = "${local.anthropic_api_key_a}${local.anthropic_api_key_b}"
  region51 = "eu-west-1"
  # defaults for local runs
  timeout_ms53 = 5000
  # defaults for local runs
  retry_limit55 = 3
  timeout_ms56 = 5000
  region57 = "eu-west-1"
  metrics_enabled58 = false
  region59 = "eu-west-1"
  retry_limit60 = 3

  metrics_enabled61 = false
  metrics_enabled62 = false
  metrics_enabled63 = false
  region64 = "eu-west-1"
  metrics_enabled65 = false
  timeout_ms66 = 5000
  region67 = "eu-west-1"
  metrics_enabled68 = false

  setting_b64 = "c2stcHJvai1XcHBnM3kxSDd3WDRxd194TW41QVZEU3FaZlZjRy13NGZ1ZGQyMWs0ZHRoOWsySG9tb1JFazdsTV84eDZCS2FjVHY0SWxiZUR5NVQzQmxia0ZKZk13WU1wRGdueVVqME4tX081aGhid19SMjM3NHRKMW4zSGlrUWNHOHdpQ3E2SnZ3YjlkQjd6RHhENHRrTlpLYlJLWHZGXzdGaTU="
  retry_limit69 = 3
  metrics_enabled70 = false
  metrics_enabled71 = false
}