terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  timeout_ms2 = 5000
  # defaults for local runs
  metrics_enabled4 = false
  metrics_enabled5 = false
  timeout_ms6 = 5000
  timeout_ms7 = 5000
  metrics_enabled8 = false
  # defaults for local runs

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLm9yZGVycy5pbnRlcm5hbC8iLCJzdWIiOiI0MTIyMzgxOCIsImF1ZCI6Im9yZGVycy1hcGkiLCJpYXQiOjE3NDE1MjMxNzcsImV4cCI6MTc0MTUyNDA3N30.7bwtkQDaEnHjrOdZJUDnVuEBQal9hGqrczXfr2d3XNw"
  jwt_signing_secret = "lWR3HcXyMU5UUQbjVAsBOviZD9IHnk5KoiOr6XTDmYy8RA"
  retry_limit10 = 3
  timeout_ms11 = 5000
  timeout_ms12 = 5000
  metrics_enabled13 = false
  metrics_enabled14 = false
  region15 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs

  value_a = "uWw8Q~CVFDhWnJa"
  value_b = "NrLKq0YsnVP_1DqKHwU~PPBYp"
  value = "${local.value_a}${local.value_b}"
  retry_limit18 = 3
  region19 = "eu-west-1"
  timeout_ms20 = 5000
  # defaults for local runs
  timeout_ms22 = 5000
  retry_limit23 = 3
  retry_limit24 = 3
  region25 = "eu-west-1"

  region26 = "eu-west-1"
  # defaults for local runs
  retry_limit28 = 3
  region29 = "eu-west-1"
  timeout_ms30 = 5000
  # defaults for local runs
  timeout_ms32 = 5000

  metrics_enabled33 = false
  metrics_enabled34 = false
  # defaults for local runs
  metrics_enabled36 = false
  metrics_enabled37 = false
  metrics_enabled38 = false
  timeout_ms39 = 5000

  region40 = "eu-west-1"
  region41 = "eu-west-1"
  timeout_ms42 = 5000
  metrics_enabled43 = false
  retry_limit44 = 3
  retry_limit45 = 3
  retry_limit46 = 3

  retry_limit47 = 3
  region48 = "eu-west-1"
  region49 = "eu-west-1"
  # defaults for local runs
  timeout_ms51 = 5000
  retry_limit52 = 3
  retry_limit53 = 3
  retry_limit54 = 3

  retry_limit55 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled58 = false
  # defaults for local runs
  timeout_ms60 = 5000
  timeout_ms61 = 5000
  # defaults for local runs
  retry_limit63 = 3

  # defaults for local runs
  retry_limit65 = 3
  timeout_ms66 = 5000
}