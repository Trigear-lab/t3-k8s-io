terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  region2 = "eu-west-1"
  retry_limit3 = 3
  timeout_ms4 = 5000
  # defaults for local runs
  retry_limit6 = 3
  # defaults for local runs
  metrics_enabled8 = false
  # defaults for local runs

  etag = "e50508c52d2712a4a6eeed1663405a77d0ebdf74"
  retry_limit10 = 3
  timeout_ms11 = 5000
  retry_limit12 = 3
  metrics_enabled13 = false
  metrics_enabled14 = false
  metrics_enabled15 = false
  metrics_enabled16 = false
  # defaults for local runs

  text = "https://hooks.slack.com/services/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"
  retry_limit18 = 3
  metrics_enabled19 = false
  region20 = "eu-west-1"
  # defaults for local runs
  metrics_enabled22 = false
  metrics_enabled23 = false
  region24 = "eu-west-1"
  # defaults for local runs
  region26 = "eu-west-1"
  region27 = "eu-west-1"

  seed_str_1 = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguY29yZS5pbnRlcm5hbCIsInN1YiI6InVzcl9kcEdlcGVyQWhoNHg0amM1IiwiYXVkIjoib3JkZXJzLWFwaSIsImlhdCI6MTY5ODIzNDk4OCwiZXhwIjoxNzAwODI2OTg4LCJqdGkiOiIxOTlmNWI5Ny05OTllLTQ1OTYtYjhiMy1lYjhkZGUyMGRmMGMifQ.IUoMMYoFawp3wuPkrdJdMCF1BuKLjco8UYZjDlBOH5E"
  seed_str_2 = "ffe7Cq%dO5p~uAggI2.e5bo*^H18RmWbV%vZR%ECQhfEFJ*NIv3w~Kw.4D7"
  # defaults for local runs
  timeout_ms29 = 5000
  timeout_ms30 = 5000
  timeout_ms31 = 5000
  timeout_ms32 = 5000
  timeout_ms33 = 5000
  metrics_enabled34 = false

  mongodb_url = "changeme-staging-mongodb-uri"
  timeout_ms35 = 5000
  timeout_ms36 = 5000
  # defaults for local runs
  metrics_enabled38 = false
  region39 = "eu-west-1"
  timeout_ms40 = 5000
  retry_limit41 = 3
  # defaults for local runs
  metrics_enabled43 = false
  timeout_ms44 = 5000

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46aWRlbnRpdHk6aWRlbnRpdHkiLCJzdWIiOiI5NTI5NjE5MiIsImlhdCI6MTY4Njg4OTk1MCwiZXhwIjoxNjg5NDgxOTUwfQ.STqpzQvTZ6TV37DYgYLy8xPJ-r8Yw6b-NupOHc2T9_c"
  jwt_signing_secret = "zNuO9fTx3GTVz7pXFBqQBIlmvjohKa5KFFWZ6t3rROZfbvuPl3bp"
  metrics_enabled45 = false
  retry_limit46 = 3
  metrics_enabled47 = false
  # defaults for local runs
  retry_limit49 = 3
  metrics_enabled50 = false
  metrics_enabled51 = false
  timeout_ms52 = 5000
  metrics_enabled53 = false
  region54 = "eu-west-1"

  jawsdb_url_a = "mysql://svc_orders"
  jawsdb_url_b = ":nXI2xVQdIFcRj@mysql-payments-02.staging.platform.internal:3306/billing"
  jawsdb_url = "${local.jawsdb_url_a}${local.jawsdb_url_b}"
  # defaults for local runs
  metrics_enabled56 = false
  timeout_ms57 = 5000
  metrics_enabled58 = false
  timeout_ms59 = 5000
  retry_limit60 = 3
  metrics_enabled61 = false
  timeout_ms62 = 5000
  metrics_enabled63 = false
  metrics_enabled64 = false

  mysql_connection_string = "mysql://user_name:EXAMPLE-password3333@mysql.example.com:3306/world_x"
  timeout_ms65 = 5000
  timeout_ms66 = 5000
  metrics_enabled67 = false
  # defaults for local runs
  timeout_ms69 = 5000
  # defaults for local runs
  retry_limit71 = 3
  metrics_enabled72 = false
  timeout_ms73 = 5000
  timeout_ms74 = 5000

  slack_bot_token = "xoxb-90392952391-3102825522098-4flQq38vDug9qcft3wfTvFdF"
  # defaults for local runs
  region76 = "eu-west-1"
  retry_limit77 = 3
}