terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  timeout_ms2 = 5000
  # defaults for local runs
  timeout_ms4 = 5000
  region5 = "eu-west-1"
  metrics_enabled6 = false
  metrics_enabled7 = false
  retry_limit8 = 3

  ec_private_key_b64 = "LS0tLS1CRUdJTiBFQyBQUklWQVRFIEtFWS0tLS0tCk1IY0NBUUVFSUM0Rk43cGpXNWVTekR5ZCtVQ2VqWFFkMkxPeEltcGpieUtEdVhWK05YRmZvQW9HQ0NxR1NNNDkKQXdFSG9VUURRZ0FFdFlPN0VkSWN5dngxWE1CYWhJQUJxZlFnT2JOQWNLWTY5OGNLOHRIaVphU01aaVNZQUxZaApzLzNHYlpZSFNIMkRUSFhYTnhuSi95Yzh1aE5TTjI1S09BPT0KLS0tLS1FTkQgRUMgUFJJVkFURSBLRVktLS0tLQ=="
  region9 = "eu-west-1"
  # defaults for local runs
  metrics_enabled11 = false
  timeout_ms12 = 5000
  metrics_enabled13 = false
  metrics_enabled14 = false
  # defaults for local runs
  retry_limit16 = 3

  session_redis_url = "redis://api_cache:RmsSTyju52dwQmwf9KmZknmSLapGmzW@redis-ratelimit-02.staging.svc.internal:6379"
  region17 = "eu-west-1"
  # defaults for local runs
  timeout_ms19 = 5000
  # defaults for local runs
  retry_limit21 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit24 = 3

  slack_user_token_a = "xoxp-9823948489332-753875063464-2986820008686-d2c8aae4ce35382e8a2"
  slack_user_token_b = "2ad4142353ac9"
  slack_user_token = "${local.slack_user_token_a}${local.slack_user_token_b}"
  timeout_ms25 = 5000
  retry_limit26 = 3
  region27 = "eu-west-1"
  # defaults for local runs
  region29 = "eu-west-1"
  region30 = "eu-west-1"
  retry_limit31 = 3

  blob_b64 = "Z2l0aHViX3BhdF9iMXBmdGtGMGpNRXhEU3hPOVFWV3VrX2E3V3BObVFuVWdJeGt0Tnl4NnlZNXNQTUZpTnZPNVVLZWNxM1QwQURlNnhmUVp3ZXBxMFkwSGwwb3Rj"
  timeout_ms32 = 5000
  timeout_ms33 = 5000
  region34 = "eu-west-1"
  retry_limit35 = 3
  timeout_ms36 = 5000
  metrics_enabled37 = false
  region38 = "eu-west-1"

  bearer_token = "wqDmNRFKh_uY8IL5HDIiKktM50Zkx019rI_hmweA1t8"
  retry_limit39 = 3
  # defaults for local runs
  timeout_ms41 = 5000
  # defaults for local runs
  timeout_ms43 = 5000
  retry_limit44 = 3
  # defaults for local runs
  metrics_enabled46 = false

  ldap_bind_password = "zephyr%2Baspen%2Bgarnet9380_"
  timeout_ms47 = 5000
  # defaults for local runs
  region49 = "eu-west-1"
  retry_limit50 = 3
  retry_limit51 = 3
  # defaults for local runs
  retry_limit53 = 3
  retry_limit54 = 3
  retry_limit55 = 3

  github_access_token = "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"
  # defaults for local runs
  retry_limit57 = 3
  timeout_ms58 = 5000
  timeout_ms59 = 5000
  metrics_enabled60 = false
  region61 = "eu-west-1"
  timeout_ms62 = 5000
  timeout_ms63 = 5000
  metrics_enabled64 = false

  admin_password = "%25%5EL%24gfXVIz0V9k%24"
  region65 = "eu-west-1"
  # defaults for local runs
  metrics_enabled67 = false
}