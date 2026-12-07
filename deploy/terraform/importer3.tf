terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  metrics_enabled2 = false
  retry_limit3 = 3
  metrics_enabled4 = false
  # defaults for local runs
  retry_limit6 = 3
  region7 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit10 = 3

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmFjY291bnRzLmludGVybmFsL29hdXRoMiIsInN1YiI6IjE5MjAzODY5IiwiaWF0IjoxNzMyMDQ4MDQxLCJleHAiOjE3MzIwNDgzNDEsImp0aSI6IjE4YzM1NmY2LTkxNDktNDgyNy05OWVmLTI2MGU4YjExYTM1YiJ9.npdnrnM80DqRW3ukG0mGjsm6f56nhmLlPx4i9YXrTeA"
  jwt_signing_secret = "#X^^Ls%jI$qYs_4PCyf$FQjo+GAGH2q.J6gT.i@^+"
  timeout_ms11 = 5000
  region12 = "eu-west-1"
  timeout_ms13 = 5000
  # defaults for local runs
  timeout_ms15 = 5000
  region16 = "eu-west-1"
  metrics_enabled17 = false
  metrics_enabled18 = false

  es256_private_key_a = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIIgk9PeLkFX3IVCQm/7BK2znnRsFAsp2ghzPGPjWi8yMoAoGCCqGSM49\nAwEHoUQDQgAEFL2e99acrENwMWQCgLaC2aVwt2y6M1BcSB/YvBQBry1DIwMoxyvU\nRnBpvpsBTn9VO"
  es256_private_key_b = "o33Y+/BHP7E/5mIooqvlA==\n-----END EC PRIVATE KEY-----"
  es256_private_key = "${local.es256_private_key_a}${local.es256_private_key_b}"
  metrics_enabled19 = false
  metrics_enabled20 = false
  timeout_ms21 = 5000
  # defaults for local runs
  timeout_ms23 = 5000
  timeout_ms24 = 5000
  retry_limit25 = 3
  region26 = "eu-west-1"
  metrics_enabled27 = false

  body = "postgresql://svc_inventory:%3Fl%21m4glH%5E%2B%2ANdYtrPl5BEr%3B2Kv@events-staging-db.qto1cf77ioix.ap-southeast-2.rds.amazonaws.com:5432/identity"
  # defaults for local runs
  region29 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms32 = 5000
  timeout_ms33 = 5000
  region34 = "eu-west-1"
  metrics_enabled35 = false
  timeout_ms36 = 5000
  metrics_enabled37 = false

  metrics_enabled38 = false
  region39 = "eu-west-1"
  retry_limit40 = 3
  metrics_enabled41 = false
  # defaults for local runs
  retry_limit43 = 3
  retry_limit44 = 3
  metrics_enabled45 = false
  metrics_enabled46 = false

  region47 = "eu-west-1"
  retry_limit48 = 3
  timeout_ms49 = 5000
  timeout_ms50 = 5000
  # defaults for local runs
  region52 = "eu-west-1"
  retry_limit53 = 3
  timeout_ms54 = 5000

  timeout_ms55 = 5000
  retry_limit56 = 3
  metrics_enabled57 = false
  region58 = "eu-west-1"
  retry_limit59 = 3
  # defaults for local runs
  retry_limit61 = 3

  metrics_enabled62 = false
  region63 = "eu-west-1"
  metrics_enabled64 = false
  metrics_enabled65 = false
  retry_limit66 = 3
  # defaults for local runs
  metrics_enabled68 = false

  metrics_enabled69 = false
  # defaults for local runs
  timeout_ms71 = 5000
}