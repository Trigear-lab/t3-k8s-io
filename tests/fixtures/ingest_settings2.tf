terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  retry_limit2 = 3
  region3 = "eu-west-1"
  retry_limit4 = 3
  retry_limit5 = 3
  timeout_ms6 = 5000
  timeout_ms7 = 5000

  mongo_uri_b64 = "bW9uZ29kYitzcnY6Ly9ldGxfbG9hZGVyOnZmNlRuZ2lBRmVGaVNNamVXTTlkMGw2SEpyTG9aeUBjbHVzdGVyMC5lcm1sZC5tb25nb2RiLm5ldC9zZXNzaW9ucz9yZXRyeVdyaXRlcz10cnVlJnc9bWFqb3JpdHkmYXBwTmFtZT1pZGVudGl0eS1hcGk="
  region8 = "eu-west-1"
  # defaults for local runs
  timeout_ms10 = 5000
  retry_limit11 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms14 = 5000
  metrics_enabled15 = false
  region16 = "eu-west-1"
  metrics_enabled17 = false

  x_a = "mongodb+srv://wor"
  x_b = "ker:HY4FDmzSl0qkf9gA2C246Qj@core.41j8n.mongodb.net/events?retryWrites=true&w=majority"
  x = "${local.x_a}${local.x_b}"
  retry_limit18 = 3
  retry_limit19 = 3
  region20 = "eu-west-1"
  retry_limit21 = 3
  region22 = "eu-west-1"
  timeout_ms23 = 5000
  region24 = "eu-west-1"

  # defaults for local runs
  region26 = "eu-west-1"
  region27 = "eu-west-1"
  metrics_enabled28 = false
  retry_limit29 = 3
  region30 = "eu-west-1"
  timeout_ms31 = 5000
  retry_limit32 = 3

  retry_limit33 = 3
  retry_limit34 = 3
  metrics_enabled35 = false
  retry_limit36 = 3
  timeout_ms37 = 5000
  region38 = "eu-west-1"
  region39 = "eu-west-1"
  # defaults for local runs

  region41 = "eu-west-1"
  metrics_enabled42 = false
  # defaults for local runs
  timeout_ms44 = 5000
  region45 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms48 = 5000
  retry_limit49 = 3
  timeout_ms50 = 5000

  timeout_ms51 = 5000
  timeout_ms52 = 5000
  region53 = "eu-west-1"
  region54 = "eu-west-1"
  region55 = "eu-west-1"
  retry_limit56 = 3
  timeout_ms57 = 5000
  metrics_enabled58 = false
  region59 = "eu-west-1"

  # defaults for local runs
  retry_limit61 = 3
  metrics_enabled62 = false
  timeout_ms63 = 5000
  metrics_enabled64 = false
  # defaults for local runs
  metrics_enabled66 = false
  timeout_ms67 = 5000

  metrics_enabled68 = false
  metrics_enabled69 = false
  retry_limit70 = 3
}