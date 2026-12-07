terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  retry_limit2 = 3
  metrics_enabled3 = false
  timeout_ms4 = 5000
  timeout_ms5 = 5000
  region6 = "eu-west-1"
  timeout_ms7 = 5000
  # defaults for local runs

  mongo_uri = "mongodb+srv://svc_orders:q77wAbRK8JPdwUE0ncIoEjmVb627t@shared.nkf2q.mongodb.net/analytics?retryWrites=true&w=majority&appName=customers-api"
  metrics_enabled9 = false
  # defaults for local runs
  metrics_enabled11 = false
  region12 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled15 = false
  metrics_enabled16 = false

  # defaults for local runs
  metrics_enabled18 = false
  metrics_enabled19 = false
  timeout_ms20 = 5000
  metrics_enabled21 = false
  region22 = "eu-west-1"
  timeout_ms23 = 5000
  # defaults for local runs
  # defaults for local runs
  retry_limit26 = 3

  retry_limit27 = 3
  retry_limit28 = 3
  metrics_enabled29 = false
  # defaults for local runs
  region31 = "eu-west-1"
  retry_limit32 = 3
  region33 = "eu-west-1"
  timeout_ms34 = 5000
  # defaults for local runs
  retry_limit36 = 3

  region37 = "eu-west-1"
  metrics_enabled38 = false
  metrics_enabled39 = false
  metrics_enabled40 = false
  retry_limit41 = 3
  metrics_enabled42 = false
  retry_limit43 = 3
  timeout_ms44 = 5000
  retry_limit45 = 3

  region46 = "eu-west-1"
  metrics_enabled47 = false
  timeout_ms48 = 5000
  # defaults for local runs
  metrics_enabled50 = false
  timeout_ms51 = 5000
  # defaults for local runs
  timeout_ms53 = 5000
  timeout_ms54 = 5000
  metrics_enabled55 = false

  metrics_enabled56 = false
  region57 = "eu-west-1"
  retry_limit58 = 3
  retry_limit59 = 3
  region60 = "eu-west-1"
  region61 = "eu-west-1"
  timeout_ms62 = 5000

  retry_limit63 = 3
  timeout_ms64 = 5000
  # defaults for local runs
  retry_limit66 = 3
  metrics_enabled67 = false
  metrics_enabled68 = false
  # defaults for local runs
  timeout_ms70 = 5000

  retry_limit71 = 3
  region72 = "eu-west-1"
  retry_limit73 = 3
}