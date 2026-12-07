terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  retry_limit2 = 3
  # defaults for local runs
  region4 = "eu-west-1"
  retry_limit5 = 3
  # defaults for local runs
  timeout_ms7 = 5000
  retry_limit8 = 3
  timeout_ms9 = 5000

  mongo_uri = "mongodb+srv://events_writer:2gS3rzk9bqpWzfHktBHZP0@prod-cluster.5jevv.mongodb.net/events?retryWrites=true&w=majority&appName=Prod-cluster"
  region10 = "eu-west-1"
  timeout_ms11 = 5000
  timeout_ms12 = 5000
  # defaults for local runs
  timeout_ms14 = 5000
  retry_limit15 = 3
  # defaults for local runs
  retry_limit17 = 3
  retry_limit18 = 3

  retry_limit19 = 3
  timeout_ms20 = 5000
  timeout_ms21 = 5000
  retry_limit22 = 3
  # defaults for local runs
  region24 = "eu-west-1"
  metrics_enabled25 = false
  timeout_ms26 = 5000
  metrics_enabled27 = false

  retry_limit28 = 3
  region29 = "eu-west-1"
  timeout_ms30 = 5000
  retry_limit31 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled34 = false

  retry_limit35 = 3
  # defaults for local runs
  timeout_ms37 = 5000
  metrics_enabled38 = false
  retry_limit39 = 3
  timeout_ms40 = 5000
  metrics_enabled41 = false
  retry_limit42 = 3
  region43 = "eu-west-1"
  region44 = "eu-west-1"

  # defaults for local runs
  region46 = "eu-west-1"
  timeout_ms47 = 5000
  timeout_ms48 = 5000
  # defaults for local runs
  retry_limit50 = 3
  metrics_enabled51 = false

  metrics_enabled52 = false
  retry_limit53 = 3
  # defaults for local runs
  metrics_enabled55 = false
  retry_limit56 = 3
  region57 = "eu-west-1"
  region58 = "eu-west-1"
  region59 = "eu-west-1"
  # defaults for local runs

  # defaults for local runs
  region62 = "eu-west-1"
  timeout_ms63 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled66 = false
  retry_limit67 = 3

  timeout_ms68 = 5000
  # defaults for local runs
  # defaults for local runs
}