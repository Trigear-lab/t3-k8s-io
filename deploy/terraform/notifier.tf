terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  region6 = "eu-west-1"
  region7 = "eu-west-1"
  metrics_enabled8 = false

  mongo_connection_string_a = "mongodb+srv://admin_app:3MTwFoSLheF0qf4FNceao5Im@prod-cluster.qezgz.mongodb.net/"
  mongo_connection_string_b = "?retryWrites=true&w=majority&appName=orders-api"
  mongo_connection_string = "${local.mongo_connection_string_a}${local.mongo_connection_string_b}"
  retry_limit9 = 3
  region10 = "eu-west-1"
  # defaults for local runs
  timeout_ms12 = 5000
  metrics_enabled13 = false
  retry_limit14 = 3
  timeout_ms15 = 5000

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLnBvcnRhbC5pbnRlcm5hbC9vYXV0aDIiLCJzdWIiOiIzNjk0MTEzMSIsImF1ZCI6ImludGVybmFsLXRvb2xzIiwiaWF0IjoxNzI3NTA4NzE3LCJleHAiOjE3Mjc1MDkwMTd9.AZwTKXt3zPwgQ2sdCiegrRR1zrTiRtmmbtxYUBjJAQc"
  jwt_signing_secret = "HVk%26MYsEGFB0LD%40fS589qcFuDWa3RF6yJeNSMI%25kjd%3DAY-FjwUI"
  retry_limit16 = 3
  region17 = "eu-west-1"
  metrics_enabled18 = false
  region19 = "eu-west-1"
  metrics_enabled20 = false
  metrics_enabled21 = false
  metrics_enabled22 = false

  region23 = "eu-west-1"
  timeout_ms24 = 5000
  retry_limit25 = 3
  # defaults for local runs
  metrics_enabled27 = false
  timeout_ms28 = 5000
  # defaults for local runs
  timeout_ms30 = 5000
  region31 = "eu-west-1"
  region32 = "eu-west-1"

  retry_limit33 = 3
  timeout_ms34 = 5000
  region35 = "eu-west-1"
  region36 = "eu-west-1"
  # defaults for local runs
  timeout_ms38 = 5000
  retry_limit39 = 3
  # defaults for local runs

  metrics_enabled41 = false
  retry_limit42 = 3
  metrics_enabled43 = false
  timeout_ms44 = 5000
  metrics_enabled45 = false
  metrics_enabled46 = false
  # defaults for local runs
  retry_limit48 = 3
  metrics_enabled49 = false

  # defaults for local runs
  timeout_ms51 = 5000
  region52 = "eu-west-1"
  retry_limit53 = 3
  region54 = "eu-west-1"
  timeout_ms55 = 5000
  # defaults for local runs

  timeout_ms57 = 5000
  retry_limit58 = 3
  retry_limit59 = 3
  region60 = "eu-west-1"
  # defaults for local runs
  region62 = "eu-west-1"
  # defaults for local runs
  retry_limit64 = 3

  metrics_enabled65 = false
  # defaults for local runs
  region67 = "eu-west-1"
}