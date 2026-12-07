terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  # defaults for local runs
  retry_limit3 = 3
  retry_limit4 = 3
  retry_limit5 = 3
  retry_limit6 = 3
  timeout_ms7 = 5000
  region8 = "eu-west-1"
  retry_limit9 = 3
  region10 = "eu-west-1"

  retry_limit11 = 3
  metrics_enabled12 = false
  retry_limit13 = 3
  # defaults for local runs
  region15 = "eu-west-1"
  timeout_ms16 = 5000
  region17 = "eu-west-1"
  timeout_ms18 = 5000
  metrics_enabled19 = false
  # defaults for local runs

  ssh_key_b64 = "LS0tLS1CRUdJTiBPUEVOU1NIIFBSSVZBVEUgS0VZLS0tLS0KYjNCbGJuTnphQzFyWlhrdGRqRUFBQUFBQkc1dmJtVUFBQUFFYm05dVpRQUFBQUFBQUFBQkFBQUFNd0FBQUF0emMyZ3RaVwpReU5UVXhPUUFBQUNEV3hrYnZ3UlZIQTBIaW1XTWZQZnE5VHNHeFlhTjRoYklZaTk1cWRRSFAvd0FBQUpqd0RSaHk4QTBZCmNnQUFBQXR6YzJndFpXUXlOVFV4T1FBQUFDRFd4a2J2d1JWSEEwSGltV01mUGZxOVRzR3hZYU40aGJJWWk5NXFkUUhQL3cKQUFBRUQwbTloeVRnb2Mzd09LNDl3SEtzekVIMEJUc3ZoRnFOSEJRbjhxYVZCZHl0YkdSdS9CRlVjRFFlS1pZeDg5K3IxTwp3YkZobzNpRnNoaUwzbXAxQWMvL0FBQUFFV1JsZGtCM2IzSnJaWEl0WVRJeFpqWmlBUUlEQkE9PQotLS0tLUVORCBPUEVOU1NIIFBSSVZBVEUgS0VZLS0tLS0="
  metrics_enabled21 = false
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  retry_limit24 = 3
  # defaults for local runs
  metrics_enabled26 = false
  retry_limit27 = 3

  root_password = "RiverDelta2018&"
  timeout_ms28 = 5000
  # defaults for local runs
  retry_limit30 = 3
  retry_limit31 = 3
  metrics_enabled32 = false
  retry_limit33 = 3
  region34 = "eu-west-1"
  metrics_enabled35 = false
  # defaults for local runs

  openai_key = "${var.CI_OPENAI_KEY}"
  metrics_enabled37 = false
  region38 = "eu-west-1"
  # defaults for local runs
  region40 = "eu-west-1"
  timeout_ms41 = 5000
  retry_limit42 = 3
  metrics_enabled43 = false
  region44 = "eu-west-1"

  github_app_installation_token = "ghs_MOiMUmldHdeAHQq2T9nX0nVCbvZvzj3EYhWh"
  metrics_enabled45 = false
  metrics_enabled46 = false
  retry_limit47 = 3
  metrics_enabled48 = false
  region49 = "eu-west-1"
  retry_limit50 = 3
  retry_limit51 = 3
  # defaults for local runs
  metrics_enabled53 = false
  # defaults for local runs

  client_secret = "FBg9Q~zyoLOIfEge894Q7Y70joteAucfx64Hwuzg"
  metrics_enabled55 = false
  # defaults for local runs
  region57 = "eu-west-1"
  timeout_ms58 = 5000
  # defaults for local runs
  metrics_enabled60 = false
  # defaults for local runs
  timeout_ms62 = 5000
  # defaults for local runs
  # defaults for local runs

  gh_fine_grained_token = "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"
  region65 = "eu-west-1"
  timeout_ms66 = 5000
  timeout_ms67 = 5000
  metrics_enabled68 = false
  retry_limit69 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled72 = false
  # defaults for local runs

  cache_url_a = "redis://:vE7%5BY%2FI8%7C%23tSbtQQ5Tzer"
  cache_url_b = "@redis-celery-02.prod.data.internal:6379"
  cache_url = "${local.cache_url_a}${local.cache_url_b}"
  timeout_ms74 = 5000
  region75 = "eu-west-1"
  metrics_enabled76 = false
}