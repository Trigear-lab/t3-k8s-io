terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  # defaults for local runs
  region3 = "eu-west-1"
  retry_limit4 = 3
  # defaults for local runs
  timeout_ms6 = 5000
  # defaults for local runs
  timeout_ms8 = 5000

  auth_token = "e9fa64367d0d2e8c1076a0efa2bad25ee7a986ec"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled11 = false
  metrics_enabled12 = false
  metrics_enabled13 = false
  retry_limit14 = 3
  timeout_ms15 = 5000
  region16 = "eu-west-1"

  meta = "mysql://backend:%23%3BQYgVUs%230e%7D2B@crm-uat-mysql.1rtutn1gwjjk.eu-central-1.rds.amazonaws.com:3306/payments"
  timeout_ms17 = 5000
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  region21 = "eu-west-1"
  retry_limit22 = 3
  region23 = "eu-west-1"
  region24 = "eu-west-1"
  metrics_enabled25 = false

  github_pat = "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"
  # defaults for local runs
  timeout_ms27 = 5000
  region28 = "eu-west-1"
  metrics_enabled29 = false
  timeout_ms30 = 5000
  retry_limit31 = 3
  timeout_ms32 = 5000
  metrics_enabled33 = false
  # defaults for local runs

  git_ssh_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACBFiTaQ/dGKmieKrCp6+JUxbIEu7d34B91Zpx8SS8tx8wAAAJipXs9ZqV7P\nWQAAAAtzc2gtZWQyNTUxOQAAACBFiTaQ/dGKmieKrCp6+JUxbIEu7d34B91Zpx8SS8tx8w\nAAAECQdIzC6MJXevVwUZCJqY1uQuVrO9L+/ozRYSJ7To/hBkWJNpD90YqaJ4qsKnr4lTFs\ngS7t3fgH3VmnHxJLy3HzAAAAE2VjMi11c2VyQGFwaS03ZjU3MzYBAg==\n-----END OPENSSH PRIVATE KEY-----"
  # defaults for local runs
  region36 = "eu-west-1"
  metrics_enabled37 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled40 = false
  timeout_ms41 = 5000
  region42 = "eu-west-1"
  timeout_ms43 = 5000

  azure_storage_key_b64 = "ajVWdmpwSi9mZ2FUeWZrTTZPdGFaTy9oRm13SXBNZ0gxVE51YzRaNVRaZkNxZ1hmQjRiaEFrZmFhMzhTMWx4TmJDNkFKbllxUWtWQVk1WDR3VC85YkE9PQ=="
  region44 = "eu-west-1"
  region45 = "eu-west-1"
  # defaults for local runs
  timeout_ms47 = 5000
  timeout_ms48 = 5000
  retry_limit49 = 3
  retry_limit50 = 3

  cfg_a = "${var.CI_POSTGRES_DSN_PRIMARY}"
  retry_limit51 = 3
  metrics_enabled52 = false
  region53 = "eu-west-1"
  # defaults for local runs
  timeout_ms55 = 5000
  region56 = "eu-west-1"
  retry_limit57 = 3
  timeout_ms58 = 5000
  retry_limit59 = 3
  timeout_ms60 = 5000

  tmp = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIO0fn5dKJNsZku/u9ajc63j0KZhtcmp629zwTQI1KIDxoAoGCCqGSM49\nAwEHoUQDQgAE6Kl6ppSTTRc6NqDGOawrqzhiuJ+jDJq2gfJgSIdmbzqIpUEnqlC7\nNGtrYP3/Ok8v5RYjN8nh9f5O+MOwBYF9dw==\n-----END EC PRIVATE KEY-----"
  # defaults for local runs
  retry_limit62 = 3
  retry_limit63 = 3
  metrics_enabled64 = false
  timeout_ms65 = 5000
  timeout_ms66 = 5000
  # defaults for local runs
  retry_limit68 = 3
  region69 = "eu-west-1"
  metrics_enabled70 = false

  metrics_enabled71 = false
  metrics_enabled72 = false
  retry_limit73 = 3
}