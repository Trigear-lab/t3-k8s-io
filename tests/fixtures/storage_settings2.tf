terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  region2 = "eu-west-1"
  timeout_ms3 = 5000
  # defaults for local runs
  metrics_enabled5 = false
  # defaults for local runs
  timeout_ms7 = 5000
  timeout_ms8 = 5000

  extra = "redis://jobs:%3DMt%7B2%2CGZPLxV91%3A5Ej~W~Tn6iPW18z%5E@redis-sessions-01.dev.infra.internal:6379"
  retry_limit9 = 3
  timeout_ms10 = 5000
  metrics_enabled11 = false
  # defaults for local runs
  retry_limit13 = 3
  timeout_ms14 = 5000
  retry_limit15 = 3
  retry_limit16 = 3
  region17 = "eu-west-1"
  metrics_enabled18 = false

  conf_b = "Heron.Island.Granite.Tango0%40"
  timeout_ms19 = 5000
  metrics_enabled20 = false
  # defaults for local runs
  retry_limit22 = 3
  timeout_ms23 = 5000
  timeout_ms24 = 5000
  metrics_enabled25 = false
  timeout_ms26 = 5000
  # defaults for local runs
  retry_limit28 = 3

  claude_api_key_a = "sk-ant-api03-edJUkEPFnC"
  claude_api_key_b = "ez6Ts5LvV3K8-vc73pVjOBlVSSVUr_QOKcaYA8nvSkEYhxJJ2spV61gR86UY8cLIEMHemCykBo9hkYs2vN3AA"
  claude_api_key = "${local.claude_api_key_a}${local.claude_api_key_b}"
  retry_limit29 = 3
  metrics_enabled30 = false
  timeout_ms31 = 5000
  # defaults for local runs
  timeout_ms33 = 5000
  region34 = "eu-west-1"
  metrics_enabled35 = false

  region36 = "eu-west-1"
  metrics_enabled37 = false
  retry_limit38 = 3
  retry_limit39 = 3
  timeout_ms40 = 5000
  retry_limit41 = 3
  retry_limit42 = 3
  # defaults for local runs
  retry_limit44 = 3

  metrics_enabled45 = false
  # defaults for local runs
  region47 = "eu-west-1"
  metrics_enabled48 = false
  timeout_ms49 = 5000
  # defaults for local runs
  # defaults for local runs
  region52 = "eu-west-1"
  # defaults for local runs

  retry_limit54 = 3
  retry_limit55 = 3
  region56 = "eu-west-1"
  timeout_ms57 = 5000
  metrics_enabled58 = false
  metrics_enabled59 = false
  timeout_ms60 = 5000
  retry_limit61 = 3
  retry_limit62 = 3

  metrics_enabled63 = false
  region64 = "eu-west-1"
  timeout_ms65 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled68 = false
  # defaults for local runs

  # defaults for local runs
  timeout_ms71 = 5000
  region72 = "eu-west-1"
}