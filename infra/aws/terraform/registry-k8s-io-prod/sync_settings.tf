terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  # defaults for local runs
  timeout_ms3 = 5000
  retry_limit4 = 3
  region5 = "eu-west-1"
  region6 = "eu-west-1"
  timeout_ms7 = 5000
  metrics_enabled8 = false

  ssh_private_key_a = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACAKD/Q3z9EVW0oxkRh+MDVIsEOlPWNT/YdBwDpMHVLfaAAAAKC1ZUGMtWVB\njAAAAAtzc2gtZWQyNTUxOQAAACAKD/Q3z9EVW0oxkRh+MDVIsEOlPWNT/YdBwDpMHVLfaA\nAAAEDTIOIvL+brKxk9VrGegb8NZ51pwGayAl/TRz9T9Ke6VAoP9DfP0RVbSjGRGH4wNUiw\nQ6U9Y1P9"
  ssh_private_key_b = "h0HAOkwdUt9o"
  ssh_private_key_c = "AAAAF2FkbWluQGlwLTEwLTE1NS0xNzktMTEwAQIDBAUG\n-----END OPENSSH PRIVATE KEY-----"
  ssh_private_key = "${local.ssh_private_key_a}${local.ssh_private_key_b}${local.ssh_private_key_c}"
  # defaults for local runs
  region10 = "eu-west-1"
  timeout_ms11 = 5000
  timeout_ms12 = 5000
  retry_limit13 = 3
  timeout_ms14 = 5000
  retry_limit15 = 3
  # defaults for local runs

  timeout_ms17 = 5000
  metrics_enabled18 = false
  retry_limit19 = 3
  # defaults for local runs
  retry_limit21 = 3
  region22 = "eu-west-1"
  timeout_ms23 = 5000
  # defaults for local runs
  region25 = "eu-west-1"
  retry_limit26 = 3

  # defaults for local runs
  region28 = "eu-west-1"
  region29 = "eu-west-1"
  region30 = "eu-west-1"
  metrics_enabled31 = false
  retry_limit32 = 3
  timeout_ms33 = 5000
  retry_limit34 = 3
  metrics_enabled35 = false

  timeout_ms36 = 5000
  metrics_enabled37 = false
  retry_limit38 = 3
  timeout_ms39 = 5000
  # defaults for local runs
  # defaults for local runs
  region42 = "eu-west-1"
  retry_limit43 = 3

  retry_limit44 = 3
  retry_limit45 = 3
  retry_limit46 = 3
  region47 = "eu-west-1"
  retry_limit48 = 3
  region49 = "eu-west-1"
  retry_limit50 = 3
  # defaults for local runs
  region52 = "eu-west-1"

  retry_limit53 = 3
  # defaults for local runs
  timeout_ms55 = 5000
  region56 = "eu-west-1"
  retry_limit57 = 3
  timeout_ms58 = 5000
  # defaults for local runs
  retry_limit60 = 3

  region61 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit64 = 3
  metrics_enabled65 = false
  retry_limit66 = 3
  retry_limit67 = 3

  timeout_ms68 = 5000
  metrics_enabled69 = false
  timeout_ms70 = 5000
}