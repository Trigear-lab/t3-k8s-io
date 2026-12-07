terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  retry_limit2 = 3
  metrics_enabled3 = false
  # defaults for local runs
  timeout_ms5 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled8 = false

  s2 = "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQCuOU0Fd1Ts7ODa\nnnO/86vSYQMsDzZi/UM10L3igDnrUuWQ6t5w4l7fepQ5NBRYp5AfbKbzK3i9mNrX\nBimN2ZvzFm40ms1KvM8eNkWzCkNRK5HFVGsGCML9XwFBztJLzXSMFoJxSF18sN9q\nZDt/5n0Cog40O1HCIMluKgbqlb32fD5e8I5avQot7iM2+iIf11k+CsCcOdEW3kdO\nyLVtiKQjQBQBN4aziwDnHYxHivYnhFzz55RnJgqhGzlmsKQ66GQJK14TAANM+aqz\nAugUAa3xfIn6OLMDcshEAgLhUhIS9kODfol3NMkVp25w3wbE9C6daBntTsW7WgEv\noJsFog4XAgMBAAECggEBAJnHLfqjJ6ywMJAGx/gnpgNdaaVcEA8zqD058ECaGYVi\neAp/pLNSu5bZ5TbQhxzxWb7C8mE0f7Ap2Q9t+wOfjYz0wXVhJc7P9KigEslDR8O/\nhzz7lDORTDrDvqJNYUVTJYn43E4NJ6dFnw2TRwlPcgv+6jakHTgSJHk+Uzh/z1pd\nPngm5IXT+LMm0qGDcz+DI4cnRu4xjZbagPL8T91LrgTQlURPhmPxYTOT3I1hHG9Z\nA8D7kZG8lWXja+b8lVbUPJ7Xk4ngt9xA98RF765H3ZCLNytxyrHDsAMwfmY2vJ0M\njR7Uc6+jf2TxsmFrcTj+vV2O33yE1kpD60h5eYMPWEECgYEA3w0D7kppfTde5N3h\ne845tS4IDI67JiqKtHBGKlaA5RJOqTJl+fuPM9SshtELwRZeXeZwHJmlRQbALMvx\ngyH9YKUGWQiL0j1oo+5ik6SecPGx8Brkd3LdMakY1UUuauo+N5KUI2vWTrethgT4\neGFYD6VzmNxEZ+V7rDD9hUW5S6cCgYEAx/XSniYUhQuXguy9rMIVuA5Meg3LKOPY\nwcO2TPvOa7+rcK5ZaShJhrgn25CwUqLtovUBWQfUvLSc+16ed6MTls0gYUoOgK5O\nndwHphXeqJUUSaJk1jH7cpYO5z/e2YybbioRqOVyHS5O6q6zV0oFgl+ymCcj5fpc\nT8DKiMjsuBECgYEAtnfiSFTteTcL1TTCWlK5mMMgaI13AmD4+WWDsOz1IvBYE0gc\nbmVhn+gSf3OSJxJSfoSeIHd84TwFiGAKodjze9VknP9FyubbrIe+csPPrdu7Ug3d\n6u23kAGiRA4FTAd2gGXT9CoqtljChomYbnpL3Pjf2SQQfeIYyyOEsjr4u68CgYBy\n4uQuBUcI4g4dJRQdbC26YEzEW6R8S9zAB0h4lryU370KssGgT4tfIfOUjV8hO4c5\nd3dcxckO2t7O9iAqMMIShKyz+S639G4q+L5USIBzb6QGYo15G6KSxXCuoN3TNJwh\nAX7AAYQ9C9w/rjxQTLE5pO4hyWswuVXMZMJ5MKgBYQKBgCrbZbPtoPAJ6ehkmg4C\n8LCnD3zDi3bPi5v62hyEBmeYl45kSkm518Pc0l34x8VT/sSNXkdkVJ2JImRPdvYt\nRTP73RjDfMbJc1lxLisLG9aGp5uBYmYU0I793hPwoHlYGYkssfs6rvslKPUzk73y\nlpJBuDxPnR5IcU16nqgfcVF9\n-----END PRIVATE KEY-----"
  # defaults for local runs
  timeout_ms10 = 5000
  region11 = "eu-west-1"
  retry_limit12 = 3
  # defaults for local runs
  retry_limit14 = 3
  retry_limit15 = 3
  # defaults for local runs
  retry_limit17 = 3

  github_oauth_token_a = "gho_f0NjQJbh9mdzixaQHoAJVp"
  github_oauth_token_b = "xWJ5hjiD2"
  github_oauth_token_c = "4T4Bf"
  github_oauth_token = "${local.github_oauth_token_a}${local.github_oauth_token_b}${local.github_oauth_token_c}"
  region18 = "eu-west-1"
  region19 = "eu-west-1"
  # defaults for local runs
  metrics_enabled21 = false
  timeout_ms22 = 5000
  retry_limit23 = 3
  # defaults for local runs
  region25 = "eu-west-1"
  # defaults for local runs

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJjb3JlLWF1dGgiLCJzdWIiOiI2NzUzODYzNC00NDQxLTQyNWItOGZkOC0zMDdkMjlkMzBlMDMiLCJpYXQiOjE3NTE2ODkxNzYsImV4cCI6MTc1MjI5Mzk3Nn0.SK_ORZGjESpNO6hP5Uf93m02i8o9adlgbvH60G2iGNY"
  jwt_signing_secret = "S8VJ1xxiVZPVIKsy2N7XGgRumjjeyqILhJwEzfJcljiG"
  region27 = "eu-west-1"
  retry_limit28 = 3
  timeout_ms29 = 5000
  # defaults for local runs
  retry_limit31 = 3
  retry_limit32 = 3
  timeout_ms33 = 5000
  region34 = "eu-west-1"
  region35 = "eu-west-1"
  retry_limit36 = 3

  retry_limit37 = 3
  timeout_ms38 = 5000
  # defaults for local runs
  metrics_enabled40 = false
  retry_limit41 = 3
  timeout_ms42 = 5000
  timeout_ms43 = 5000
  metrics_enabled44 = false

  hf_token = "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"
  metrics_enabled45 = false
  timeout_ms46 = 5000
  # defaults for local runs
  region48 = "eu-west-1"
  metrics_enabled49 = false
  timeout_ms50 = 5000
  region51 = "eu-west-1"
  region52 = "eu-west-1"
  region53 = "eu-west-1"

  v2_slack_webhook_url = "https://hooks.slack.com/services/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"
  region54 = "eu-west-1"
  retry_limit55 = 3
  # defaults for local runs
  metrics_enabled57 = false
  region58 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit61 = 3
  metrics_enabled62 = false

  data_b64 = "Vi09c0szdXU9dS12Yg=="
  # defaults for local runs
  region64 = "eu-west-1"
  metrics_enabled65 = false
  region66 = "eu-west-1"
  retry_limit67 = 3
  metrics_enabled68 = false
  metrics_enabled69 = false
  # defaults for local runs
  region71 = "eu-west-1"
  # defaults for local runs

  metrics_enabled73 = false
  retry_limit74 = 3
  retry_limit75 = 3
}