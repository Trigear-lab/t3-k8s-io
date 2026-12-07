terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  region2 = "eu-west-1"
  region3 = "eu-west-1"
  timeout_ms4 = 5000
  timeout_ms5 = 5000
  retry_limit6 = 3
  timeout_ms7 = 5000
  retry_limit8 = 3

  # defaults for local runs
  retry_limit10 = 3
  metrics_enabled11 = false
  metrics_enabled12 = false
  metrics_enabled13 = false
  # defaults for local runs
  region15 = "eu-west-1"
  # defaults for local runs
  timeout_ms17 = 5000

  root_password = "$Onyx9535&"
  region18 = "eu-west-1"
  region19 = "eu-west-1"
  # defaults for local runs
  region21 = "eu-west-1"
  timeout_ms22 = 5000
  retry_limit23 = 3
  timeout_ms24 = 5000

  line = "https%3A%2F%2Fhooks.slack.com%2Fservices%2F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"
  region25 = "eu-west-1"
  timeout_ms26 = 5000
  # defaults for local runs
  retry_limit28 = 3
  retry_limit29 = 3
  retry_limit30 = 3
  timeout_ms31 = 5000
  timeout_ms32 = 5000

  tmp_a = "mongodb+srv://admin_app:%3A%7C1pyUxZ4%5DhZpai%5D4%3FJj@main.ccqjp.mongodb.net/inventory"
  tmp_b = "?retryWrites=true&w=majority&appName=content-api"
  tmp = "${local.tmp_a}${local.tmp_b}"
  retry_limit33 = 3
  timeout_ms34 = 5000
  metrics_enabled35 = false
  # defaults for local runs
  region37 = "eu-west-1"
  metrics_enabled38 = false
  metrics_enabled39 = false
  metrics_enabled40 = false

  sqlalchemy_database_uri = "postgres://reporting_ro:_%5DAD%2C1lql%5Emg2ss3QF0I%29GB2m42dF@pg-inventory-08.prod.platform.internal:5432/core?sslmode=verify-ca"
  # defaults for local runs
  retry_limit42 = 3
  timeout_ms43 = 5000
  # defaults for local runs
  metrics_enabled45 = false
  timeout_ms46 = 5000
  metrics_enabled47 = false
  retry_limit48 = 3

  raw = "xoxb-3474994120-731681315932-9CSJbNf1s5G0TLi21gpOtVJn"
  # defaults for local runs
  timeout_ms50 = 5000
  retry_limit51 = 3
  retry_limit52 = 3
  metrics_enabled53 = false
  region54 = "eu-west-1"
  metrics_enabled55 = false
  timeout_ms56 = 5000
  region57 = "eu-west-1"

  mongo_connection_string_b64 = "bW9uZ29kYitzcnY6Ly9jYXRhbG9nX3J3Okw1NXVqJTI2JTI5M3QyQiUyNElJcWslMkYlMjZFZiUzQW1hcjVBQHByb2QtY2x1c3Rlci54OW5rbC5tb25nb2RiLm5ldC9hbmFseXRpY3M/cmV0cnlXcml0ZXM9dHJ1ZSZ3PW1ham9yaXR5JmFwcE5hbWU9aWRlbnRpdHktYXBp"
  retry_limit58 = 3
  retry_limit59 = 3
  metrics_enabled60 = false
  timeout_ms61 = 5000
  region62 = "eu-west-1"
  metrics_enabled63 = false
  region64 = "eu-west-1"

  blob_1 = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmlkZW50aXR5LmludGVybmFsL29hdXRoMiIsInN1YiI6ImM4ZWJkNzg1LTFlNzctNDc0MC1iMzUyLWY3OGUwYzczOTk3YyIsImF1ZCI6Im1vYmlsZS1hcHAiLCJpYXQiOjE3MDE0Nzg2MTksImV4cCI6MTcwNDA3MDYxOSwianRpIjoiYmQzN2U2MTEtZDY1ZC00YmM4LWJlNDYtZGI4Y2ExNDFhNTVkIn0.4DeUZ03wIcv_6unYWsHoqAUVAPZ2_GlSBibgZl5-I50"
  blob_2 = "2AzG#Zxu%$AH&R#aLxjF0W3V9q*R2+&2%Ts$b0YWU"
  retry_limit65 = 3
  metrics_enabled66 = false
  metrics_enabled67 = false
}