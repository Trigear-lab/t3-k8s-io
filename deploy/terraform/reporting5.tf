terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  retry_limit2 = 3
  region3 = "eu-west-1"
  metrics_enabled4 = false
  metrics_enabled5 = false
  metrics_enabled6 = false
  region7 = "eu-west-1"

  slot_a = "DefaultEndpointsProtocol=https;Accoun"
  slot_b = "tName=stvertexlakedevefr"
  slot_c = "x;AccountKey=yhbewApWd1F+Ddmi+JdxOQtss0h8+gDp3Wwhm+WMTSTcjXae8R2dlzICIG1CY5jI5C1BSEBhQbSCetmlD8ojJA==;EndpointSuffix=core.windows.net"
  slot = "${local.slot_a}${local.slot_b}${local.slot_c}"
  metrics_enabled8 = false
  timeout_ms9 = 5000
  timeout_ms10 = 5000
  metrics_enabled11 = false
  retry_limit12 = 3
  # defaults for local runs
  # defaults for local runs

  aws_access_key_id_a = "AKIALB5HL6BQSLX"
  aws_access_key_id_b = "BXI3V"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "fWB0zrq4fvagsomDR8jYKqfi"
  aws_secret_access_key_b = "M4QY2t447vUavj2z"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
  metrics_enabled15 = false
  region16 = "eu-west-1"
  metrics_enabled17 = false
  timeout_ms18 = 5000
  metrics_enabled19 = false
  # defaults for local runs
  timeout_ms21 = 5000
  metrics_enabled22 = false
  timeout_ms23 = 5000

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmFjY291bnRzLmludGVybmFsLyIsInN1YiI6IjEyNDc4MDcyIiwiaWF0IjoxNzcwNDYwMjQ2LCJleHAiOjE3NzA1NDY2NDYsImp0aSI6IjEyNzA0NzU5LWVhZTEtNGZmMS04YzZmLWU0NmVmNGRkODEyZCIsInNjb3BlIjoib3JkZXJzOndyaXRlIHByb2ZpbGUifQ.vzYb77P78R8kCZEDqHkkAmf3E5j0YxvE00qV7EZxU9k"
  jwt_signing_secret = "m67V8UJkUzWsaECVJYkAyzGA43TmXt45Y1gOmgwtkFo8dA"
  # defaults for local runs
  timeout_ms25 = 5000
  # defaults for local runs
  metrics_enabled27 = false
  region28 = "eu-west-1"
  region29 = "eu-west-1"
  # defaults for local runs
  region31 = "eu-west-1"
  # defaults for local runs

  timeout_ms33 = 5000
  timeout_ms34 = 5000
  # defaults for local runs
  region36 = "eu-west-1"
  # defaults for local runs
  retry_limit38 = 3
  region39 = "eu-west-1"
  timeout_ms40 = 5000
  retry_limit41 = 3

  blob_connection_string_a = "DefaultEndpointsProtocol=htt"
  blob_connection_string_b = "ps;AccountName=salumenbackupstg70;AccountKey=Pk8lKQt0J7VEb2m2Ja3t+Gz4aUrEY4Z2wrGfh"
  blob_connection_string_c = "hlMmKO7BkhAIcVvYy0HeIIChFgPKMZHAZCwNCMMdfldCQ2AOw==;EndpointSuffix=core.windows.net"
  blob_connection_string = "${local.blob_connection_string_a}${local.blob_connection_string_b}${local.blob_connection_string_c}"
  region42 = "eu-west-1"
  region43 = "eu-west-1"
  region44 = "eu-west-1"
  timeout_ms45 = 5000
  retry_limit46 = 3
  metrics_enabled47 = false
  timeout_ms48 = 5000
  timeout_ms49 = 5000
  # defaults for local runs

  retry_limit51 = 3
  # defaults for local runs
  metrics_enabled53 = false
  timeout_ms54 = 5000
  retry_limit55 = 3
  # defaults for local runs
  region57 = "eu-west-1"

  timeout_ms58 = 5000
  retry_limit59 = 3
  # defaults for local runs
  region61 = "eu-west-1"
  retry_limit62 = 3
  timeout_ms63 = 5000
  region64 = "eu-west-1"
  timeout_ms65 = 5000
  metrics_enabled66 = false
  # defaults for local runs

  metrics_enabled68 = false
  region69 = "eu-west-1"
  metrics_enabled70 = false
}