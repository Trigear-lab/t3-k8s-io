terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  # defaults for local runs
  timeout_ms3 = 5000
  region4 = "eu-west-1"
  # defaults for local runs
  retry_limit6 = 3
  # defaults for local runs
  retry_limit8 = 3

  mysql_url = "mysql://wp_user:s_tYU%7BQ%280VwzqZ%5D%2B%24aD5%2Bo.OFV8%5DE5F@cms-prod-mysql.sta2owkna3oj.eu-west-2.rds.amazonaws.com:3306/customers?ssl-mode=REQUIRED"
  retry_limit9 = 3
  metrics_enabled10 = false
  region11 = "eu-west-1"
  timeout_ms12 = 5000
  metrics_enabled13 = false
  # defaults for local runs
  timeout_ms15 = 5000
  region16 = "eu-west-1"

  slack_token = "${var.STAGING_SLACK_OAUTH_TOKEN_DEFAULT}"
  timeout_ms17 = 5000
  timeout_ms18 = 5000
  metrics_enabled19 = false
  retry_limit20 = 3
  metrics_enabled21 = false
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  retry_limit24 = 3

  service_token_b64 = "RkQyMzQ2REU2MzMyNkQ5QThFMjlGRjY4MzcyNjFGQkE="
  retry_limit25 = 3
  retry_limit26 = 3
  timeout_ms27 = 5000
  timeout_ms28 = 5000
  metrics_enabled29 = false
  region30 = "eu-west-1"
  timeout_ms31 = 5000
  timeout_ms32 = 5000
  region33 = "eu-west-1"
  region34 = "eu-west-1"

  # defaults for local runs
  # defaults for local runs
  timeout_ms37 = 5000
  timeout_ms38 = 5000
  # defaults for local runs
  retry_limit40 = 3
  metrics_enabled41 = false
  timeout_ms42 = 5000
  region43 = "eu-west-1"
  retry_limit44 = 3

  timeout_ms45 = 5000
  retry_limit46 = 3
  timeout_ms47 = 5000
  # defaults for local runs
  timeout_ms49 = 5000
  metrics_enabled50 = false
  region51 = "eu-west-1"
  # defaults for local runs

  # defaults for local runs
  # defaults for local runs
  timeout_ms55 = 5000
  metrics_enabled56 = false
  timeout_ms57 = 5000
  region58 = "eu-west-1"
  retry_limit59 = 3
  region60 = "eu-west-1"

  root_password = "BasaltReef81@"
  # defaults for local runs
  region62 = "eu-west-1"
  # defaults for local runs
  metrics_enabled64 = false
  region65 = "eu-west-1"
  metrics_enabled66 = false
  retry_limit67 = 3
  region68 = "eu-west-1"
  # defaults for local runs
  timeout_ms70 = 5000

  blob_connection_string = "DefaultEndpointsProtocol=https;AccountName=stgarnetapptest75719;AccountKey=dSnBT4r53HToBgYCU/cAnvLvE67Ee6Y89hnZBHPlDP67gsmGrkBldDVHNMA2cBGNmhB5FYLmkNJu02akGCJOWA==;EndpointSuffix=core.windows.net"
  timeout_ms71 = 5000
  region72 = "eu-west-1"
  # defaults for local runs
}