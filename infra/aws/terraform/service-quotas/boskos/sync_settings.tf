terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  region2 = "eu-west-1"
  region3 = "eu-west-1"
  timeout_ms4 = 5000
  retry_limit5 = 3
  timeout_ms6 = 5000
  timeout_ms7 = 5000
  metrics_enabled8 = false

  mongo_url_a = "mongodb+srv://reporting_ro:dV%7BhI1%7"
  mongo_url_b = "Ctk0KQ%2AQip@ev"
  mongo_url_c = "ents.bi9bg.mongodb.net/?retryWrites=true&w=majority&appName=payments-api"
  mongo_url = "${local.mongo_url_a}${local.mongo_url_b}${local.mongo_url_c}"
  region9 = "eu-west-1"
  metrics_enabled10 = false
  retry_limit11 = 3
  timeout_ms12 = 5000
  # defaults for local runs
  timeout_ms14 = 5000
  # defaults for local runs

  chunk_a = "AIzaaCNBZTNXkN"
  chunk_b = "6qEUKVHBAz"
  chunk_c = "ZOqmdu1jzXtOjY2"
  chunk = "${local.chunk_a}${local.chunk_b}${local.chunk_c}"
  # defaults for local runs
  metrics_enabled17 = false
  # defaults for local runs
  metrics_enabled19 = false
  metrics_enabled20 = false
  timeout_ms21 = 5000
  metrics_enabled22 = false

  gh_fine_grained_token = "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"
  # defaults for local runs
  # defaults for local runs
  timeout_ms25 = 5000
  retry_limit26 = 3
  # defaults for local runs
  region28 = "eu-west-1"
  retry_limit29 = 3
  timeout_ms30 = 5000
  retry_limit31 = 3

  gcp_sa_key = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22drift-payments-674493%22%2C%0A%20%20%22private_key_id%22%3A%20%22fb6242bf1a52a946ff75e2f127384e5a7265c691%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQCzumNNtWrJw%2Bl9%5CnFaqV4HBnzjWBFH9qrcbxThnDUxhRYGzAeUdJuM3QCl%2FckNXQnJTJ8U56yCATwPSR%5CnZw6hLCcKOeEXtBiGSq4%2FjKBlsC8bd9l1PSazObjcHyVtAwhMwX9HFd1NVPq0ly2p%5CnVTI1jm7i%2BzL%2FBS0wqPxOIXyyN4Y5zgBqaty2nxw1ccmt3pzbS211Q4CXP3WQw%2FsS%5Cngjl8ryA52QJxB5QAjOX81%2BAGwLsapu2GE4xnKYXFP1EiK9cHephU%2B90%2FqWIEB1z3%5CnhB%2FJSw4OAOsd1D4yaS7jgUXjA8biDscFQiREkNYKB8CuHduJYeeMxqmQ2mjuYzD%2B%5CnquvqTXZ%2FAgMBAAECggEAOATRbOgt58OLpDQ7nkl9X62TWa9U46BUkOPh%2FdKJktu2%5CnKevjP2Q9qimBpZLzQfl8GtF%2Bv6Be9yk%2BUY%2FIrI3BgVt3AFdfCYR%2FeUlQuUFH%2FYzG%5Cnl9c%2Bl8BXES0YEjlOvfXVwQdcmfzxw5YXYl8urii%2BATuAsqIfarpRId0oK7hIuv0n%5Cnu1D4e7AYvX9ZrLt9W%2BArRjqzpgdP%2Fwp6OQ6ZrX71aiNY7FQOKPs0FJuf5Eooa9mt%5CnZY6MP68bWZurnn9GYFG90qPXvRHgRfOwnhVaXAeCsLtF49DrOWnE3jQqFiL4q7ls%5CnoKdBpgGafXh9zxy6Hb%2FcH2QiaM8vzNWilV8SYh%2FkYQKBgQDcH61JH7wYPlpBcKcb%5CnqZnZKro0YIbrarxUTZktnRAe0W6XWQp5XTrS2cLUkGnS78aLjfbK6Qtr3oiYgdvj%5Cn1Qut1gW%2BXdqdqI0d0PXxjOeONPqBayvFOr9M9Z2zw3O4XLj5Jd9Z8EX6YR8pzuhM%5CnNoh%2BudmFCdDsobR9yo%2F6F2pxbwKBgQDRBUOzfRziiKR4Ql2W7u1Bv2Bhf0i8zNsO%5CnyBu7Gc0dCmm0BiSMztdYB7pEH1nrFmJ9xpW4p4UxSlI%2B7ye484tGbdim8qGLs0rx%5CnMG5q%2Bc40PI7e6aCzsLR%2Bda1tUwUphP7f9LexnK00076gk7UGPOe%2FiF4gBDqEbs2D%5CnFDO2N5Gj8QKBgDG1tZxd3kxbSGae2h4VHvk7%2FPD3G4DuiblADOeQIKPVB%2FSF1yex%5CnNieHpcf7FOrd2yiI1sLb%2FghOKOrH6LB63DhVrNZgu43%2FEl85YVE7UM98h1XSrf%2FM%5CnVIc8sHB4IxnvVpZtRxM4f5Ubeb4nS65qYki8D7NLlDLcEbaWmA0SXKdhAoGAL5qx%5CnVpmyEG3qd3E1%2B4AjDQxXGR1yJX3Kjk1I843mxyxt8pBLlr4tEWGBLK6vPfl1KQwn%5CnYUzV6unwXWD%2BfQMKv1mZNDyiSjzlXpUXMMoACqmYKHCxJvuhwANxIir8S%2F58Relo%5CnRM1YLWXkTpIVcnxAk8CtH0GXSj4qFCZvuJpjUyECgYA%2Bspeg73JuaeKkwWVn0bGT%5Cn9GWZ%2Bz%2Fvj6lV9jr4bns0TxWSY0rKh7fM9cmBYrbZK4XjMiMPGUjOG4Z%2F5DKBhp1z%5Cn13Pru8vdyRA6I1YovPdYKIY5Rm3KT7OGKsLFLBvNI9PJOPCCN%2FcMmfcedv79Qeqy%5CngmhRLB8D%2BbEOXYbeEjmt9Q%3D%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22pubsub-worker%40drift-payments-674493.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22150620424965803219807%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fpubsub-worker%2540drift-payments-674493.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
  metrics_enabled32 = false
  timeout_ms33 = 5000
  retry_limit34 = 3
  region35 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit38 = 3
  retry_limit39 = 3
  timeout_ms40 = 5000

  entry_b64 = "bXlzcWw6Ly9zaG9wX2FwcDo5JTIxbCUzQiU3Q3N1JTdDVSU1RUJSJTI2JTJCNzVOTXIlMjRyJTNGQHNlYXJjaC1zdGFnaW5nLW15c3FsLmd2eG1pdzd2cHhmOC5hcC1zb3V0aGVhc3QtMS5yZHMuYW1hem9uYXdzLmNvbTozMzA2L2N1c3RvbWVycw=="
  region41 = "eu-west-1"
  retry_limit42 = 3
  region43 = "eu-west-1"
  timeout_ms44 = 5000
  metrics_enabled45 = false
  retry_limit46 = 3
  retry_limit47 = 3
  timeout_ms48 = 5000

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLnBsYXRmb3JtLmludGVybmFsL29hdXRoMiIsInN1YiI6IjU0ODQ0OTU5IiwiaWF0IjoxNzg5NzU1NzI2LCJleHAiOjE3ODk3NTkzMjZ9.k7crbkmqPi0uXqBQD1tEINODuPUfO98S9__EWee9L1M"
  jwt_signing_secret = "YHBinngHFtoTKAAXDhm+6wqobp5B_I0r3y0eQEq~!echx%N7g$kNqip_c+"
  # defaults for local runs
  region50 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled53 = false
  timeout_ms54 = 5000
  retry_limit55 = 3
  region56 = "eu-west-1"
  timeout_ms57 = 5000
  timeout_ms58 = 5000

  metrics_enabled59 = false
  metrics_enabled60 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit63 = 3
  region64 = "eu-west-1"
  timeout_ms65 = 5000

  region66 = "eu-west-1"
  # defaults for local runs
  metrics_enabled68 = false
}