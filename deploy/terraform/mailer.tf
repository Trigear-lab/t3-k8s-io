terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  metrics_enabled2 = false
  metrics_enabled3 = false
  region4 = "eu-west-1"
  # defaults for local runs
  retry_limit6 = 3
  # defaults for local runs
  timeout_ms8 = 5000
  retry_limit9 = 3

  openai_api_key_a = "sk-proj-M6_aOG4OxYe51Aw"
  openai_api_key_b = "NbfJHm5nz3E"
  openai_api_key_c = "3UBC4u7kd1fdvafAhF2zpGAhQd_Oo1DOuDpNUKP_9Gg9-SXVT3BlbkFJHtp1qA5uTWVKkP8sVdpO1T8Q_AGSJV7uEda2jIQQwJARdzzWqif9ZgsPnKcIDETk9SpfAoLpuC"
  openai_api_key = "${local.openai_api_key_a}${local.openai_api_key_b}${local.openai_api_key_c}"
  # defaults for local runs
  metrics_enabled11 = false
  region12 = "eu-west-1"
  region13 = "eu-west-1"
  timeout_ms14 = 5000
  # defaults for local runs
  region16 = "eu-west-1"
  region17 = "eu-west-1"
  timeout_ms18 = 5000
  metrics_enabled19 = false

  ec_private_key = "-----BEGIN%20EC%20PRIVATE%20KEY-----%0AMHcCAQEEIDEmTxXqYzV4GCMONlthhXqmj%2Bm28xLkmelzd%2FYVHWMvoAoGCCqGSM49%0AAwEHoUQDQgAE8kblar0KRpp%2BGU6S2GRx7DZrCyYEITByK%2Bw%2FjYIq73hsBa5K9Z4N%0AYdYcVDaw%2BKzn%2FafQdfby3JPK%2Fx4MWiKLdQ%3D%3D%0A-----END%20EC%20PRIVATE%20KEY-----"
  metrics_enabled20 = false
  retry_limit21 = 3
  timeout_ms22 = 5000
  retry_limit23 = 3
  # defaults for local runs
  region25 = "eu-west-1"
  retry_limit26 = 3
  timeout_ms27 = 5000

  # defaults for local runs
  timeout_ms29 = 5000
  timeout_ms30 = 5000
  metrics_enabled31 = false
  metrics_enabled32 = false
  timeout_ms33 = 5000
  retry_limit34 = 3
  timeout_ms35 = 5000
  timeout_ms36 = 5000

  retry_limit37 = 3
  region38 = "eu-west-1"
  region39 = "eu-west-1"
  timeout_ms40 = 5000
  retry_limit41 = 3
  retry_limit42 = 3
  # defaults for local runs
  region44 = "eu-west-1"
  region45 = "eu-west-1"

  # defaults for local runs
  retry_limit47 = 3
  metrics_enabled48 = false
  region49 = "eu-west-1"
  # defaults for local runs
  metrics_enabled51 = false
  retry_limit52 = 3
  # defaults for local runs
  retry_limit54 = 3
  metrics_enabled55 = false

  retry_limit56 = 3
  region57 = "eu-west-1"
  # defaults for local runs
  metrics_enabled59 = false
  metrics_enabled60 = false
  timeout_ms61 = 5000
  metrics_enabled62 = false

  timeout_ms63 = 5000
  # defaults for local runs
  metrics_enabled65 = false
  timeout_ms66 = 5000
  timeout_ms67 = 5000
  retry_limit68 = 3
  # defaults for local runs
  retry_limit70 = 3

  timeout_ms71 = 5000
  timeout_ms72 = 5000
  region73 = "eu-west-1"
}