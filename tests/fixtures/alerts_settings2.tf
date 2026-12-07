terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  # defaults for local runs
  region3 = "eu-west-1"
  retry_limit4 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms7 = 5000
  region8 = "eu-west-1"

  raw_b64 = "aExqWk51UzZ1b2JmRUphdW9CNHR0V0ROUXhJb1BsZGk2aWpDY1Z4aUZiOA=="
  # defaults for local runs
  retry_limit10 = 3
  metrics_enabled11 = false
  metrics_enabled12 = false
  retry_limit13 = 3
  timeout_ms14 = 5000
  region15 = "eu-west-1"

  slack_webhook_b64 = "aHR0cHM6Ly9ob29rcy5zbGFjay5jb20vc2VydmljZXMvVDFWMVNKNkRRL0IzWDJYQjFLRC9nMjN6dWlJOG53aEV4ZExpZGxCbWtsTjI="
  metrics_enabled16 = false
  metrics_enabled17 = false
  # defaults for local runs
  region19 = "eu-west-1"
  metrics_enabled20 = false
  metrics_enabled21 = false
  # defaults for local runs

  ec_private_key = "-----BEGIN%20EC%20PRIVATE%20KEY-----%0AMHcCAQEEIE3P8gcJ9w9hxv6keV2xPOEMcM33Jfsv%2BnnxowGJcMRToAoGCCqGSM49%0AAwEHoUQDQgAEHWSCUo2SqE7L2qCXY4Qz1a6%2BphB0ixKpzQGGupt0%2F6YFhBAWqklL%0AFJ7MNhnAI%2BpPuooW9FxGQn%2BokJOyEWB1Qw%3D%3D%0A-----END%20EC%20PRIVATE%20KEY-----"
  metrics_enabled23 = false
  metrics_enabled24 = false
  timeout_ms25 = 5000
  metrics_enabled26 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled29 = false
  timeout_ms30 = 5000
  retry_limit31 = 3
  timeout_ms32 = 5000

  github_app_installation_token_a = "ghs_1nDbmhocqg"
  github_app_installation_token_b = "VtKA1vAgPOO9KgZVSNOd"
  github_app_installation_token_c = "25I6cx"
  github_app_installation_token = "${local.github_app_installation_token_a}${local.github_app_installation_token_b}${local.github_app_installation_token_c}"
  region33 = "eu-west-1"
  timeout_ms34 = 5000
  timeout_ms35 = 5000
  timeout_ms36 = 5000
  timeout_ms37 = 5000
  region38 = "eu-west-1"
  region39 = "eu-west-1"
  # defaults for local runs
  retry_limit41 = 3

  server_key_b64 = "LS0tLS1CRUdJTiBSU0EgUFJJVkFURSBLRVktLS0tLQpNSUlFcEFJQkFBS0NBUUVBNFBpeDNhditCOHJWc2VnbFhLV0c3UldYM3EzeE53djkxQXNqK1ZWdDRnajduTmR2CmMzcnd3Tm5JczhNWnRZam4xeVZCQU9hWG1MZGpsbXNuajMwYngxRFpKdHJIVnZxTXJnamJuNTdqMHYzdWUvVGIKZjJnR3ExVEFnTllEM3BjanJuSkx2RXAzYlJGZzE4cGgwWTN5eVZDRm5EVitITHQ2c0s0MWk2Y3cvZ0NCWUg5cgpGdW5vQURnL2N4ZHRTejRpUlYvbzZUZkJqOXg2QWZyZW0yYUJQK2FBdHQrWSt3QzBWdVUwcUFNZ1laWGkxdWIyClZkTjF5bDhjdzNKZ0hFMWx1VVdUekloeHpERzl2U1lXcmt0S2RHZ0VnNmxvd2hOTXQrMGlLaWZ3aFhoSWFCUGYKZlJnUElOU2hpY3hKT21rRmVyQkJCaUZ0Rld4aDVFNG15cnQyK3dJREFRQUJBb0lCQVFDVzdJQjJrL0hCeklONwo3SjlUL2YvOGdXWDNEMzRwVGJRbFVxdjVreVE2WlloVytmaGM0bmN0Q1cycG14TmVROUEwOTFzYWZaZnA3ZTJ6CmRZTitzWkczTHpmZTV4cWY4VW43WHhubmhiS1ZVNkZ3S3g0dDVOM0Vod0QxN1oxKzhLb1JWOEFUTzJuUEU3K0MKUk5WR3ZoSEltR3BxRjBEWmliU1BYdSt4RnFLNVl0OEpqV2p1K3IwcFJvL1o5amRtd3NLRHp4NnNWS2N5TDNhago3UUt3N0tXVkVuai95NHdMWmREem9ib3d2NittbEp5Tk1DTlFUS2Q4Q2M0bTRoMXYvU0kyd3N5VStJU21YSUJpCnc4VmUwS1FPRW82bldrYjZhYWd4WnArTVZUS2R2VnNjRnUrN1FsQ3BpMjhKbSt2VE1WLzhyTmpqTGJnTmxMUWwKU1UxQmd6MFJBb0dCQVB2YUZvSFErZ2QwRWhmUmptaHB2cVNzditUTzU1T2R3c3dBVHM0TVlRZUhIbDFBdmp5cQpZbEttc0Q1R3BNQzhSN1VkOEtra1FXNzUzYW4xWnMxWU5oMDVlY29VNSsvbGdLWWZtRDNnTEZvaWc2RklUVDdwCmdHRHRLVzF6V25DQTVWTk9nSHg5bnRxTXZ6UkVOOUx4czhXZ3lvR3lZSXNPa0dQN3NYMXlGQlZGQW9HQkFPU3QKUkkwejQzeFR6M1hOb3NWS25xaG10eFVxbStaL0hET3k1Nmw4WjREUXdsK25uck5ZeTJhSk50bWFGUkJRNHZuNAp3RnQzNHFNWFdUbHBtamNwdDNuQ2U2N3ZManZUYkhNNzJUejVvN2JQbWFxd056N29qeTNyZnEybXcwSWVCKzRkCnJMUnIwbGJsN1Q4NFQyNS9tT1hTRVNEL0pYZm9ISFpQWXJBUG1YOC9Bb0dCQUprUENJQ3FsVmwwUkE2dnI0RnIKU281ZjRsdFhGMHdTSTdIQk9pTmxTSTYvb2tlQU1sMUNHM0VwbHBDeWRDd2lBTjVrckw3T3B1bWY5d1AwZlI2cwp6bTVpWU03Y2Q3ekcyTEdkSC9QeXltR1krakJKZFpDWGJncjU5eVJxWjN0YUNvVGZmNXlvNTZMZ3lNOGw2bHRMCnd6cUhKcXM5MGdpUXVGWGJRQm9CKzR5VkFvR0FmR25vaWdwWkVpTm5FK2kxVGpHeThGd3g3OG9tMTlrQU53QjMKR2JjZGVQQWJVSCtaMEduWEFBcFhWVHlIaVVENHZKZWgwQ0lCcEVubnVWekRFcEFYeXA4Tk83ZlZwNmIzc2hvMQpydjhERzBzSGg5NG5zSXBHbSswc0ZyNU1MWVM1Tzh2WlVxLzIyR0J3RzUwL1doY0IwTWZobWRvM1FHMkFUcjRTCkswZlJjM0VDZ1lCUjVHOC9QY0xNSXRGVXE0T29CUWV3THplVE1ld21pUGJvYkpOMEh6Z1loYnppMTZwQ051VlMKS0I1VFNMUFVxS3VJTHMwVkc1aFZ3T21xbGh0ajBrTzJRYzBsb1F2Y1JGVDZ3VHhBU1FNTkhEZURwWWdLdVpBTwpDNlBKUzhyWThjQno1M2FaQnhzU1F5YlhQdWR5V1c1N0EyTUp5N0JtQ1IyVVhlQkdscjV1VUE9PQotLS0tLUVORCBSU0EgUFJJVkFURSBLRVktLS0tLQ=="
  retry_limit42 = 3
  # defaults for local runs
  retry_limit44 = 3
  metrics_enabled45 = false
  retry_limit46 = 3
  timeout_ms47 = 5000
  # defaults for local runs
  timeout_ms49 = 5000
  region50 = "eu-west-1"
  # defaults for local runs

  timeout_ms52 = 5000
  region53 = "eu-west-1"
  region54 = "eu-west-1"
  retry_limit55 = 3
  retry_limit56 = 3
  retry_limit57 = 3
  retry_limit58 = 3
  # defaults for local runs
  # defaults for local runs

  metrics_enabled61 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled64 = false
  timeout_ms65 = 5000
  # defaults for local runs
  # defaults for local runs

  # defaults for local runs
  metrics_enabled69 = false
  timeout_ms70 = 5000
}