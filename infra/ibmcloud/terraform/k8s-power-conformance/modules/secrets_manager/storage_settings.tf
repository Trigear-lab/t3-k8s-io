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

  private_key = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpAIBAAKCAQEAsNcfqqROszeAB7hb3Mv2qasAaCkjjKEybJuY8IoMaIiyUvP2\nj1f9SYh2ZL2JF4O7ovcwnnDz1k/tXSRXuVlrpoFst41T5kY0lxpp9DaN8bLlQs8v\n63uWgYvU33YIk0uHRmHfq27/WAqQB9hWVIf7hBkum0hORyIO+g7WUy4rS+ZSLSic\nOmrgqvbhsL9tJpCmPeSYrJ/t4AtJXM7KyYbMGNjRXdaP4J3h918HKJAXoIURGW9I\nwBDsTbAXeUltuqWVDEjlU7xsf2zyAb/xwBKnNPJ47tsKj36X4Ck4tFh75QJYiULj\nY2BS8U23rjwKUMl637ZMnrrJHUTqkYgM3SvvQQIDAQABAoIBAENW59wXDVD5hWtr\nLK/7i0Y4s8L2R285wvXQmoCeUPNNenpUJEOZgf4KVOsvsZCevUjlUEJFSNUHQqAB\nQtZ10qRpDHko/BXoDgasLESusYakVOEH/HtzaHCUSs99Ju7QCAcpJf8mGV3xR791\nBgrSbVh0Lmc7NXOo6IMYO00Ze6s+uqOKqDcY8EdMhW7yZR6j16F6+8IqHnT6J0Bg\nz9M10gwgyMSn5QR+CtBH2m2p98gxapmoyPz+EddujbGvJ8tiEGnyG+i51XEq7txR\n1aFjICuefaV0uQhgBjyorH0i2Bbpcln+3Tp6V9DIQ85niffk0PAebo6sLu7k8q6M\neQSIILECgYEA6oxD23LgVx+3Q54cjxT+VWir9Nszsli3jArBwd1UdfUHcz9jH6hU\nBgryuKgPWi+MAg5FwgghXODRhFiWKNlDaiGXB6mnUMBxqgiqV4sZ8ElPfI9AQ0IK\nyMDVppBFrtABikiKhdVX64sPRuh4ib0GqlunpbEpuGG0tXEwPK4p5psCgYEAwQOv\nk+nKjc8RCdQv2nz76M16+e7S2QUApZ5zxwZROIkjbEKicbFs3d6G3iPjnOFuDdJ2\nRTZ9IiQdga/FWV7XRpKIHflMO8LqtC6/VShd7M8CiXFY5XMw8NgGDJp/z6YozJOC\nvoqMqxILg3Sw1CpnGVakGt+rbr83ZcuzxVc/sVMCgYAHXJmwpJ1n/qXY6HiLASSu\nd5eWGt83hNNWAOxt8k15WlR+iInK75Sbj/JoW1YIBaAGXH5SBcFOUfwhhEpKQ+96\nwE0mP2vx++hVZuo5zzLkONjW1wQ0WDlQbcUG8lZNk1fJCFfYtYaJ7RZwqlFGOXmh\nFTlg2PuvPtnWLBRQg0LrawKBgQCEXNG4XriwXRLzKZcTf2iFcvxlj3j6qKqT6UC+\neL+URL+NC3k4/JKK6IKWrgf2WsXNJspClqZjll7Bw9dTfW2mEPDVlVPJG9c2b2R4\nsrEOp7u2o4tx9nfWgl5LoFwL+4e5G2Oq5XqoCjzpDkoBhX6kar0pTL/Ut772ySXk\nK/wazwKBgQDfARBx2AMZFnY55pE3AXXLz/bM+auDDjSax1tJB+TxV9RWwAqcS8Ja\nx7y+uVvyUI1t2HTqpedK0VCGBT6meMfSUsjyD5QEs7XaLzwTfCOHOD1k7fTJvZq2\nloKv7YPqmG8nqHYNIBTxbyXThvIDa4VBKD2aAc2SjbSSsUlC2b9ePA==\n-----END RSA PRIVATE KEY-----"
  timeout_ms67 = 5000
  retry_limit68 = 3
  metrics_enabled69 = false
}