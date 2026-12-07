terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  # defaults for local runs
  metrics_enabled3 = false
  region4 = "eu-west-1"
  metrics_enabled5 = false
  region6 = "eu-west-1"
  # defaults for local runs
  metrics_enabled8 = false
  metrics_enabled9 = false

  prop_b64 = "aHR0cHM6Ly9ob29rcy5zbGFjay5jb20vc2VydmljZXMvVDRRNVFQRlYySFkvQlQ1QUFFQlNWL2ZidktQRUM0TTA2b0tpME1Rb2haMGR5Ng=="
  # defaults for local runs
  metrics_enabled11 = false
  # defaults for local runs
  metrics_enabled13 = false
  timeout_ms14 = 5000
  retry_limit15 = 3
  retry_limit16 = 3
  metrics_enabled17 = false

  aws_access_key_id_a = "AKIACIQ"
  aws_access_key_id_b = "VGPC5J5B5XPOW"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "QlDV49pT2Z5Qr9nf"
  aws_secret_access_key_b = "79NWbEg"
  aws_secret_access_key_c = "IMoo84dRO5r7AE6ic"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}${local.aws_secret_access_key_c}"
  timeout_ms18 = 5000
  metrics_enabled19 = false
  timeout_ms20 = 5000
  retry_limit21 = 3
  # defaults for local runs
  retry_limit23 = 3
  retry_limit24 = 3

  redis_password = "Orbit2025-"
  # defaults for local runs
  region26 = "eu-west-1"
  region27 = "eu-west-1"
  metrics_enabled28 = false
  # defaults for local runs
  region30 = "eu-west-1"
  metrics_enabled31 = false
  timeout_ms32 = 5000
  timeout_ms33 = 5000
  metrics_enabled34 = false

  conf_b = "sv=2021-12-02&ss=b&srt=sco&sp=rl&se=2022-12-21T22%3A50%3A12Z&st=2022-12-20T22%3A49%3A42Z&spr=https&sig=efHnHewfLvmkTMD7E3KHbuhrCiGnqgOZpmcp23ERaQ0%3D"
  # defaults for local runs
  # defaults for local runs
  timeout_ms37 = 5000
  timeout_ms38 = 5000
  region39 = "eu-west-1"
  retry_limit40 = 3
  timeout_ms41 = 5000

  api_key = "3fef90eaed74627ff0989f3cb7d6ae25d502dfcf"
  timeout_ms42 = 5000
  timeout_ms43 = 5000
  timeout_ms44 = 5000
  region45 = "eu-west-1"
  # defaults for local runs
  retry_limit47 = 3
  metrics_enabled48 = false
  metrics_enabled49 = false
  timeout_ms50 = 5000
  metrics_enabled51 = false

  ec_private_key = "-----BEGIN%20EC%20PRIVATE%20KEY-----%0AMHcCAQEEIAEARmER9Ptt35HfbtKHotTSwjLqk5QMeSsDn9bIYaa0oAoGCCqGSM49%0AAwEHoUQDQgAEckgnyWQx4rCglaJxABD7J%2B1%2BXqmsHgLOeXvn1y5B5matMUGXwDED%0AXPXg3THQbM5%2F9ytR00w0mB452cbqotDV9w%3D%3D%0A-----END%20EC%20PRIVATE%20KEY-----"
  timeout_ms52 = 5000
  metrics_enabled53 = false
  metrics_enabled54 = false
  metrics_enabled55 = false
  metrics_enabled56 = false
  timeout_ms57 = 5000
  region58 = "eu-west-1"
  timeout_ms59 = 5000
  metrics_enabled60 = false

  slack_user_token = "xoxp-4212780104972-2204547821382-55663331426-9bef083d767efe70bb75aa7a25eb53c5"
  region61 = "eu-west-1"
  # defaults for local runs
  retry_limit63 = 3
  # defaults for local runs
  metrics_enabled65 = false
  # defaults for local runs
  # defaults for local runs

  slack_webhook_a = "https://hooks.slack.com/services/TJ4JHONHAI1/BPVXZS9W0TH/Ro2kGuBNEDm"
  slack_webhook_b = "vDCPOItbe4ghg"
  slack_webhook = "${local.slack_webhook_a}${local.slack_webhook_b}"
  # defaults for local runs
  timeout_ms69 = 5000
  retry_limit70 = 3
}