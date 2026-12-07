terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  region2 = "eu-west-1"
  region3 = "eu-west-1"
  timeout_ms4 = 5000
  region5 = "eu-west-1"
  # defaults for local runs
  region7 = "eu-west-1"
  # defaults for local runs
  metrics_enabled9 = false
  metrics_enabled10 = false

  # defaults for local runs
  timeout_ms12 = 5000
  retry_limit13 = 3
  retry_limit14 = 3
  region15 = "eu-west-1"
  retry_limit16 = 3
  retry_limit17 = 3

  private_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIO/83HTbD1XlWI59yWwlIioCOiHbmHd8NNv+HUXfqW5GoAoGCCqGSM49\nAwEHoUQDQgAEROIGPQCzJsnAFgO0BHLWOjVRZ0YBeXEWsgdeWK/BR5F84h/RcX07\ndYf7Uq+bJ4H9udeNreNb8LytnBuhg+9tBg==\n-----END EC PRIVATE KEY-----"
  region18 = "eu-west-1"
  metrics_enabled19 = false
  metrics_enabled20 = false
  region21 = "eu-west-1"
  metrics_enabled22 = false
  retry_limit23 = 3
  region24 = "eu-west-1"
  region25 = "eu-west-1"
  region26 = "eu-west-1"
  metrics_enabled27 = false

  data = "8b34d977583a58df51e4f482882c95a436c1b40488b166b518a74d85485ea3e2"
  # defaults for local runs
  region29 = "eu-west-1"
  metrics_enabled30 = false
  # defaults for local runs
  # defaults for local runs
  region33 = "eu-west-1"
  retry_limit34 = 3

  deploy_key_a = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACDMA9EAWcMuJf48xr8pFD9gSrAv7lkkbmI8eWZLOjyTggAAAJh9opbRfaKW\n0QAAAAtzc2gtZWQyNTUxOQAAACDMA9EAWcMuJf48xr8pFD9gSrAv7lkkbmI8eWZLOjyTgg\nAAAEB+c2owe8kSwegb3oDpLP6Rg6D9EsVKsnjvTL52pctvMMwD0QBZwy4l/jzG"
  deploy_key_b = "vykU"
  deploy_key_c = "P2BK\nsC/uWSRuYjx5Zks6PJOCAAAAD2RldkBqdW1wLTRiOTA0ZQECAwQFBg==\n-----END OPENSSH PRIVATE KEY-----"
  deploy_key = "${local.deploy_key_a}${local.deploy_key_b}${local.deploy_key_c}"
  region35 = "eu-west-1"
  retry_limit36 = 3
  timeout_ms37 = 5000
  retry_limit38 = 3
  timeout_ms39 = 5000
  retry_limit40 = 3
  retry_limit41 = 3

  retry_limit42 = 3
  metrics_enabled43 = false
  metrics_enabled44 = false
  region45 = "eu-west-1"
  timeout_ms46 = 5000
  timeout_ms47 = 5000
  # defaults for local runs
  region49 = "eu-west-1"

  es256_private_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEINtA24ZxdXzjxDWFnZqTZuATIOISFlWhfwBTODTL6l33oAoGCCqGSM49\nAwEHoUQDQgAEQP/zKWdF3iG60VqOKsEEQtF63E1Cyn8FuoKfWN43RElLUVvNgAPn\nti4U8desCZM9KKgJiWvhUKSBihu3fVE5BA==\n-----END EC PRIVATE KEY-----"
  region50 = "eu-west-1"
  retry_limit51 = 3
  region52 = "eu-west-1"
  retry_limit53 = 3
  metrics_enabled54 = false
  retry_limit55 = 3
  metrics_enabled56 = false

  github_oauth_token = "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"
  region57 = "eu-west-1"
  # defaults for local runs
  timeout_ms59 = 5000
  timeout_ms60 = 5000
  metrics_enabled61 = false
  metrics_enabled62 = false
  region63 = "eu-west-1"
  retry_limit64 = 3

  openai_key = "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"
  retry_limit65 = 3
  region66 = "eu-west-1"
  # defaults for local runs
}