terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  retry_limit2 = 3
  timeout_ms3 = 5000
  retry_limit4 = 3
  metrics_enabled5 = false
  timeout_ms6 = 5000
  metrics_enabled7 = false
  retry_limit8 = 3
  # defaults for local runs

  extra = "sk-ant-api03-iT8PqdyBJX_vw-X3rqW1wqRIJ-QnuYA3xPIQepmq1p5OnWOumhYNkwbL4yAfnLUwjRBIjR84_cASc5xiZmw5giQ_BMD1FAA"
  timeout_ms10 = 5000
  timeout_ms11 = 5000
  retry_limit12 = 3
  retry_limit13 = 3
  metrics_enabled14 = false
  metrics_enabled15 = false
  retry_limit16 = 3
  region17 = "eu-west-1"

  # defaults for local runs
  timeout_ms19 = 5000
  retry_limit20 = 3
  metrics_enabled21 = false
  metrics_enabled22 = false
  # defaults for local runs
  timeout_ms24 = 5000
  region25 = "eu-west-1"

  signing_key_b64 = "LS0tLS1CRUdJTiBFQyBQUklWQVRFIEtFWS0tLS0tCk1IY0NBUUVFSUdjaXdOS3FhaFExUEFwZEFLVjdRaEsyaDlVcnE1MVpuQWhrOXZ0TEFic3ZvQW9HQ0NxR1NNNDkKQXdFSG9VUURRZ0FFM2ZoeU13L2tZRzI3T0lqQjBySWlHNGR2dEhjVUJDemg0K3Y1c3c1UlBpVzk0VFp4WDBwcQpjV0JjU3ZUVFRTaDArRlJKbS9YZXlBYm56S1pDZ3dlaXV3PT0KLS0tLS1FTkQgRUMgUFJJVkFURSBLRVktLS0tLQ=="
  metrics_enabled26 = false
  metrics_enabled27 = false
  region28 = "eu-west-1"
  retry_limit29 = 3
  region30 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  region33 = "eu-west-1"
  retry_limit34 = 3

  azure_storage_connection_string = "DefaultEndpointsProtocol%3Dhttps%3BAccountName%3Dsummitappprod0dok7%3BAccountKey%3DAm639nBlTPV1I7J5jFv136s0D8AlfdTMAzl%2FJK3PdqkSp24hgjgFqCOMqJEOi0DcVv33%2BujxX5Y8DP1eZcFJpQ%3D%3D%3BEndpointSuffix%3Dcore.windows.net"
  timeout_ms35 = 5000
  region36 = "eu-west-1"
  timeout_ms37 = 5000
  metrics_enabled38 = false
  metrics_enabled39 = false
  region40 = "eu-west-1"
  metrics_enabled41 = false
  timeout_ms42 = 5000
  # defaults for local runs

  retry_limit44 = 3
  metrics_enabled45 = false
  metrics_enabled46 = false
  retry_limit47 = 3
  metrics_enabled48 = false
  retry_limit49 = 3
  # defaults for local runs
  region51 = "eu-west-1"

  client_secret_a = "S9P2Q~hbhq193j"
  client_secret_b = "ntNGn8tRSbHztNr08L9lUA"
  client_secret_c = "z2.-"
  client_secret = "${local.client_secret_a}${local.client_secret_b}${local.client_secret_c}"
  region52 = "eu-west-1"
  metrics_enabled53 = false
  region54 = "eu-west-1"
  region55 = "eu-west-1"
  # defaults for local runs
  region57 = "eu-west-1"
  metrics_enabled58 = false

  azure_web_jobs_storage = "DefaultEndpointsProtocol=https;AccountName=sablemediatestdnwg;AccountKey=+Cr0RMqbvO2kDyS57ZcDbGcn2yQOR3Y9nT7QM38zNLXhN09teObxPCHi3KOZptgsDlZIu0mw/JiIna5f9e6dxw==;EndpointSuffix=core.windows.net"
  region59 = "eu-west-1"
  timeout_ms60 = 5000
  region61 = "eu-west-1"
  region62 = "eu-west-1"
  retry_limit63 = 3
  # defaults for local runs
  region65 = "eu-west-1"
  metrics_enabled66 = false

  timeout_ms67 = 5000
  retry_limit68 = 3
  metrics_enabled69 = false
}