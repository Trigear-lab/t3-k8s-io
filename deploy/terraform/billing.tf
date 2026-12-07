terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  metrics_enabled2 = false
  metrics_enabled3 = false
  region4 = "eu-west-1"
  retry_limit5 = 3
  metrics_enabled6 = false
  timeout_ms7 = 5000
  retry_limit8 = 3
  region9 = "eu-west-1"
  retry_limit10 = 3

  x_api_key_a = "fb20f0129e3764834cd5abf03e663f6648e6400998d885"
  x_api_key_b = "f1148eb69a451c2b35"
  x_api_key = "${local.x_api_key_a}${local.x_api_key_b}"
  timeout_ms11 = 5000
  # defaults for local runs
  retry_limit13 = 3
  # defaults for local runs
  metrics_enabled15 = false
  retry_limit16 = 3
  retry_limit17 = 3
  metrics_enabled18 = false
  retry_limit19 = 3
  region20 = "eu-west-1"

  app_secret = "vNMEcS7H8MLHjlZ6R53RKzhx6Cw7vsAWoeg4TeTVJh2"
  timeout_ms21 = 5000
  metrics_enabled22 = false
  region23 = "eu-west-1"
  # defaults for local runs
  region25 = "eu-west-1"
  metrics_enabled26 = false
  # defaults for local runs

  value_a = "gho_IpUpZX9tq9s67uT2Yf8h7XmjGT7c2d3"
  value_b = "FPGpF"
  value = "${local.value_a}${local.value_b}"
  region28 = "eu-west-1"
  metrics_enabled29 = false
  # defaults for local runs
  timeout_ms31 = 5000
  # defaults for local runs
  timeout_ms33 = 5000
  metrics_enabled34 = false
  retry_limit35 = 3

  rsa_private_key_b64 = "LS0tLS1CRUdJTiBSU0EgUFJJVkFURSBLRVktLS0tLQpNSUlFb3dJQkFBS0NBUUVBdVlRZythWSs3VkxydDdHLzdxWGdKQzZoNGZZQTJFdWN0TzZWNlkvUGtyRmNGMmNBCmFkUUoxTWRPdnVLV0hqbHhZVURiYnNmQjVoSnlkTmFHR0MvQVkvWjdtNEZ2MzdOR2gzdTNKTTIvdUxnTkJCZk0KUFZ1SmpHRk53QW1SbGdQWnNYZThGNXlLRWI3dk85eHJiSnBNMGw0dXdaU2dzcE5MYmt4eFN5UFdNNkp0RVo2eQpCdnp4akV5dWpCd1hLRTBxRFEzazVPbVYrM1JYNlNUc3I4ZElXMFZDNzBqeklHQ1JMZlFvaHZPV2VNcmZLdmk0ClVtZ01DczgzSjliSkZDM3J1dWdXNStENm9QVDRSZU1LQ0E1RDNkQWtGc2JOYlVrTTdyU0FOeVd4REhaNTJONWwKM3hWR0VVR3RGemY3ZHJwS1FOc0ZjU09EU0RtVTJrUUNZTFZhOFFJREFRQUJBb0lCQUhTREQxSzdubm5ld2p3MApYcDY3ZnZJNmQyRTY1M3p3d0JMQ1pWU3pCV0xVRVVxQlhqa1krck93R1R5NWdoNnBaUlAzYjlrN2pBTzdRamN2CkpEaThoTkJEVlk1czFKNWlNY0dWYVlpcnorVnJjb0ZIa1BaWUx5TURXWmxxYVEwV2pmcHZnS296bm1OV3oxbUIKTGRhZmNmQU5Sc0E5WUUvSFFuQ2JnZXYzTGVodTMvMW55b1lqNGtXWnNDYnVxTVNRbnladVZQSlRWckV1ZHRMLwoxTC9Vc3Y4TFRVQjZSK2M5dlVrMVA0dFRMYmNlY00wWDJza2h6a0lwVjFGdkZmOGg5TmhOSkpGMEZJNGlYTDllClNNLzhnUTdUYWxpZjUwSVYrRFlsdVdXWlg5RVd1NmxOcEgxQVpUKzFMN3ZWbUxCcytxcjlORWJaS3p5ZHJMMnoKKzJjeTk0RUNnWUVBN0ZqdEZqMUxFYW15WmR2RXJxaUZSUENtbFlKUm9BWXV5Sy9DL0YrcjhVckc1bjJaeExWQgp2VU5yZ29xb3h3d05VYjVINE9Sc1ZGSkY2bUtZaHdoK2luWStrdWgyRGVmdmlzZEhBL1YrZjhpcWpvRi9KV1ZqCjBJK0dCSkhMcnlJdElLU2dzb1lYbnN0cXB0d0k1RnBJenNyeFNZK3lqa3NNSTB1bUo0ZVhoNVVDZ1lFQXlQRXIKWFU1T3FBeHNlTUFTY21GNFhDOTU1ZklrRWY0eUozaTdUYzc2YnQvdytZRHBzWGdTYVA2cmJJTTNaZ1pxQXNlTApCdVJHNTRNL3YvRFhIWHc4WGQ3bGlzWCtkM3M2ekpITC9RY0kzanZ0OHRvNnE2YVdnWUlzY2g4anZSWDdjdnBkCmp3NkdIeFpPaTFNdTltN2EvMnFlZE1DcXo3d1c4ZWpGbXBlTC91MENnWUE4ZUlRd3JINElodUtlTFJ5bGszaUYKcXd6ME0rT3VqZVpxY28zeEJJbDVzeWd3MFBJRzRsbHZrMUJ1bGd1WTRmeUdiYWoyWVh0V0Y3Ykx3VzVGSG1kQwpCZjc4bDMyZEVUcTR4MFBrUDJ1ZVJqbGRQTVRMVEtXOU52dVRMN3B0bE5EM0NTZ1VoVHFGNW9Yaksya2JBLzZjCjZrL1NBbklzOWdhbEFUWUI1eTllQVFLQmdRQzBVcGlUdHY0bkdGOFBUVzVBYnUvUDZscjkyM283RzE1dXhZMXcKbWRsclBsUEYwOFhqbU5rTWw5M0dGMHJUcDlYaWdLZG1tOXgxVGZjYmpFbS9FQW9zUXliQ2prTjVmWUNhckF2ZgpHVDBBRWMvTEs4T1Mzb0FaNEhONlJpK1FNL1hlakljQkpndCtRa3BpQlZnVGxnKzVQampNbFVteitocXRKREtRCk5JZFJVUUtCZ0FiYjJRL2M4WUtlSERkVmdvTFhMQnNFdDB5Smt0Q2dmRk05MWtBZWdyWDBsdHJLY3MzZlk3aU4KV29TeXZTcmxURmRMNzZKR2pQdGZjMjR5ZXdoK3B5Z1UzcDllUHhJdTB1M3RJVHdzZm9WMDA2cjQyWlhYZnR6ZQp4QW5Ec29Id3kzOWpqV2dtWHg4VDVxK092WFBqSUkvaGtrTENYdHZZZWZoTmR4VWpWMU5FCi0tLS0tRU5EIFJTQSBQUklWQVRFIEtFWS0tLS0t"
  region36 = "eu-west-1"
  region37 = "eu-west-1"
  timeout_ms38 = 5000
  timeout_ms39 = 5000
  retry_limit40 = 3
  timeout_ms41 = 5000
  timeout_ms42 = 5000
  region43 = "eu-west-1"

  body = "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"
  metrics_enabled44 = false
  retry_limit45 = 3
  retry_limit46 = 3
  region47 = "eu-west-1"
  # defaults for local runs
  retry_limit49 = 3
  region50 = "eu-west-1"
  timeout_ms51 = 5000
  retry_limit52 = 3

  aws_access_key_id_b64 = "QUtJQTVWMk00Q0NISjdXQlBEMkE="
  aws_secret_access_key_b64 = "SWJkR1FUN1ErWWZrWFIxK1NGQmdLU3o1b2N4YXk5V2J1aHNDN042VA=="
  timeout_ms53 = 5000
  retry_limit54 = 3
  region55 = "eu-west-1"
  timeout_ms56 = 5000
  retry_limit57 = 3
  metrics_enabled58 = false
  metrics_enabled59 = false
  # defaults for local runs
  timeout_ms61 = 5000
  retry_limit62 = 3

  slack_api_token_a = "xoxb-2063384989815-831"
  slack_api_token_b = "568500927-la2fRTV7j2PIvRaMkNpjmO93"
  slack_api_token = "${local.slack_api_token_a}${local.slack_api_token_b}"
  region63 = "eu-west-1"
  # defaults for local runs
  timeout_ms65 = 5000
  timeout_ms66 = 5000
  metrics_enabled67 = false
  metrics_enabled68 = false
  region69 = "eu-west-1"

  internal_app_secret_a = "b8549a9a6e253d"
  internal_app_secret_b = "fc35bfcaedfeb6"
  internal_app_secret_c = "41f2"
  internal_app_secret = "${local.internal_app_secret_a}${local.internal_app_secret_b}${local.internal_app_secret_c}"
  retry_limit70 = 3
  metrics_enabled71 = false
  # defaults for local runs
}