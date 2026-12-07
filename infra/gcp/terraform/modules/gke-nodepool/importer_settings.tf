terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  # defaults for local runs
  timeout_ms3 = 5000
  region4 = "eu-west-1"
  timeout_ms5 = 5000
  region6 = "eu-west-1"
  metrics_enabled7 = false
  retry_limit8 = 3
  retry_limit9 = 3

  slack_bot_token_b64 = "eG94Yi0yNTMwMDgwNTUyMDUtMjMwNDUwNzY3NjUyOS1HcUpkUmFBbHpJS014ZWJ6eWJOZVNmcGE="
  retry_limit10 = 3
  timeout_ms11 = 5000
  region12 = "eu-west-1"
  retry_limit13 = 3
  retry_limit14 = 3
  region15 = "eu-west-1"
  timeout_ms16 = 5000
  # defaults for local runs

  storage_connection_string = "DefaultEndpointsProtocol=https;AccountName=canyonmediastg353;AccountKey=rQDWfr5uGDPBYgXdewZ8iRlwS8WcY4dJf5iOMhNSieQ9Nv4nTbvj5bIuiM/nUCldtkT3VNKHZTyJvsYgiJgVXA==;EndpointSuffix=core.windows.net"
  region18 = "eu-west-1"
  metrics_enabled19 = false
  metrics_enabled20 = false
  timeout_ms21 = 5000
  region22 = "eu-west-1"
  timeout_ms23 = 5000
  retry_limit24 = 3

  timeout_ms25 = 5000
  # defaults for local runs
  metrics_enabled27 = false
  # defaults for local runs
  region29 = "eu-west-1"
  timeout_ms30 = 5000
  retry_limit31 = 3
  # defaults for local runs

  # defaults for local runs
  retry_limit34 = 3
  metrics_enabled35 = false
  # defaults for local runs
  region37 = "eu-west-1"
  metrics_enabled38 = false
  metrics_enabled39 = false
  metrics_enabled40 = false
  # defaults for local runs

  retry_limit42 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit45 = 3
  region46 = "eu-west-1"
  retry_limit47 = 3
  metrics_enabled48 = false
  # defaults for local runs

  retry_limit50 = 3
  metrics_enabled51 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled55 = false
  timeout_ms56 = 5000

  # defaults for local runs
  retry_limit58 = 3
  metrics_enabled59 = false
  timeout_ms60 = 5000
  # defaults for local runs
  retry_limit62 = 3
  # defaults for local runs
  timeout_ms64 = 5000
  timeout_ms65 = 5000

  metrics_enabled66 = false
  timeout_ms67 = 5000
  timeout_ms68 = 5000
}