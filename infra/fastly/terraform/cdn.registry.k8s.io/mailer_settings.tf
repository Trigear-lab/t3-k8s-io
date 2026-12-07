terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  # defaults for local runs
  timeout_ms3 = 5000
  timeout_ms4 = 5000
  # defaults for local runs
  metrics_enabled6 = false
  region7 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  timeout_ms11 = 5000
  timeout_ms12 = 5000
  # defaults for local runs
  retry_limit14 = 3
  retry_limit15 = 3
  region16 = "eu-west-1"
  retry_limit17 = 3

  metrics_enabled18 = false
  region19 = "eu-west-1"
  region20 = "eu-west-1"
  region21 = "eu-west-1"
  region22 = "eu-west-1"
  retry_limit23 = 3
  timeout_ms24 = 5000
  # defaults for local runs
  retry_limit26 = 3

  result = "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"
  region27 = "eu-west-1"
  # defaults for local runs
  region29 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit32 = 3
  retry_limit33 = 3
  timeout_ms34 = 5000
  region35 = "eu-west-1"

  private_key_pem_b64 = "LS0tLS1CRUdJTiBQUklWQVRFIEtFWS0tLS0tCk1JSUV2Z0lCQURBTkJna3Foa2lHOXcwQkFRRUZBQVNDQktnd2dnU2tBZ0VBQW9JQkFRREFLblVTMTJFWXhocVIKTkx1dDgyenBhMGJESWI0WGJWMk02TVR0bXczNElPeVBDTHp0UkJPTzFKeXpOcHMrRm1WVThWcDlHQjFVWnBadgpmN29Ndmp4Nmp1TTZUeThXTUhneEQ5K0t5VWQzTUYxWFY1UGNueXd3UGpON1BPUTdkNkYvb3dFZDhNb3V4bmllClM3eFlOeXNBVWhwRStVc2VRQStBNjFHSm1rZkM2aWpTbnNhL3FaZDFxaW5vTWhzS2l6OCtPWVlkRXJqc3VtK1kKUEZrc1h1ckNRSG95TjUwZnY5R2tiOUNPaTViZHF5QkVRQThWbkRMbGNJOWcrS3JMeWhZazM3QWpMcngveVdhMAp0TDRoZ1hyb2Y2eG9zMnljYkNYWDIrZWZuSjNpam9meWZWVUZGWlN4TFdYbGNZblAvd2pqcURKVEtPWnliemtrCnBjOTU2eWtWQWdNQkFBRUNnZ0VBYUlGdWc5MmZ6M0pGRm56Z0tGeSsrVDQvRUhXMFJGZFV6Z0gwdnVkWk5IenIKU1dwT0hKYXVNRG9PTWlSYlR1dXRGZ0hmM1RJVkdVWmxQNlB0MFdwUHg3TVhmaWw4Q1F3NUFTMkp1NWQxQnl2RgpSMis0V1A0emNOVVMrRTJJTFpNRXdENHNxRlRBRDZvZUJMQlpjSHdvSlplQTg4dkRmMk1GUzI0dVBMQXJvS0wzClQyT21MUW8wQWZwTmNuVDdGWXl6U24zMnN1djJQVGxmZUJXYjhmbFhKVUNmV3Z0V1ZSeSt5cWtROVB1MVJ5dXEKdVUwczF1d2FBWDFFQ3RPcWhoOVBuSi9zMkJhUzM0NWF4TG9UMTRjRFlyRU1yTDQrS1ZGVjBTTzQzVmNJQ1NOYgpJWllqbG9zcms2cjlmVFVQWFFrZ05id1VzNlNOcDNzVWVFd3hzUUErRFFLQmdRRDBJV2VxN2dZNWl2bWxoL2JECnFiczIyanFDMkhNM3kvNjZhT3dQY2lBQWcvRHRacDVSeW9kNXJYbmFmUmNUNHN2b2ZZV1B6SCtwNUttQ3N1V2cKaGZMVE5rZ2p4Yjg2bkoxQWNwb2NPN2J0eG5JR1owYytycEVsQ1VoSTdRVXFuL0xuMGhXQVIyQmR4NFhjWXdhWApYbTVnSFZYQTdWRCtMSlFoYnFDSHdZTDZHd0tCZ1FESmdrVG82c1NRclFZQ20yb2NoclAvNjdnblZ6RmdvNVYvCmJ0K0V6dnpLTkVHdTFIakJFNGlMK05ST1BqM3RtZlo3eUYzczBJR3JMSnloc3hqaVpWRWFxb0RCRE43NEtpUzYKTTFTSzhjWG5tZ3VHNURRclNmMzVsYnFEc0trQ1k3QlUxbWcxNENFWkx6eWJTUW5BMkpycUdrc1pYR2tlWGFkMgpwSDlGbVp1Y2p3S0JnUUNMVmltU0VJcHkrMVFqV3lmSFl5K2NUZy9KTUhzS1pKNzlpL2IzbGQ2WURMWk0rUjN4CmR0Tzk2Zm83YnR2bUdMTGkvZ2xtR29UZTFjaTk5UmRFZUU4d3A3R2k0VEdVNVdDSE1TR3ViWktwd1hMQkh0ODEKOG5LYkhlSW81VWJtbmlZSWxBcDdqY0Y5cE94TTdpUUw3dlMyWE9mZDFsVTh6UHE2M2lZM2RZWW84d0tCZ0FXcgplS3psRGlyVDgzdFhUQ0VKV1Q4MkxyUk1xOE1BVjFDQ21oOXVnNFpjK2d3bFJsQ0ljQ3NnRVRreVh5TzBWVThlClVDWTlwNmhkVlBybnd5ZDdtbENadzQyckF3c1FoSUFJdWJRL0lVWm0relFNYjd0WUZhRlVLUzlUWlM0QUNCSWIKQmt1ZHh0Q2lsNTMyN0NOVTlPYnBYbnVVTWhEOHFaMlkrMHZHQ3E3WkFvR0JBSk1NZXJza0VUM1dFNitSNzJIUgp6dFZibVM3Q3FVNEduV1dPOVNTLzZMQ0xZM3A5L2JMOHk0eXpUWW9jaU8xR3k4eWFBekxhOW1YRU05aWhoVnZZClZnamZUeUFiYXBYRXEwMmk3Sy95OFcyOFRneHFIeWwvL2t4Ti9Ucy90RE9rNmlVZUI2ekU5RkJkSDBQdWFYTVQKSVBVQzBiN0RLTUtnZEoxRUxyUWpJbmZTCi0tLS0tRU5EIFBSSVZBVEUgS0VZLS0tLS0="
  metrics_enabled36 = false
  timeout_ms37 = 5000
  metrics_enabled38 = false
  region39 = "eu-west-1"
  region40 = "eu-west-1"
  # defaults for local runs
  retry_limit42 = 3
  timeout_ms43 = 5000
  metrics_enabled44 = false
  # defaults for local runs

  openai_api_key = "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"
  # defaults for local runs
  region47 = "eu-west-1"
  region48 = "eu-west-1"
  # defaults for local runs
  retry_limit50 = 3
  timeout_ms51 = 5000
  retry_limit52 = 3
  # defaults for local runs
  region54 = "eu-west-1"

  hf_token_b64 = "aGZfcXhDWE9UYWdlVnRGcXpLdEZwdWJMSWVaU1dCZHp4bVpaSQ=="
  # defaults for local runs
  # defaults for local runs
  timeout_ms57 = 5000
  metrics_enabled58 = false
  region59 = "eu-west-1"
  metrics_enabled60 = false
  # defaults for local runs

  anthropic_api_key = "${var.PROD_CLAUDE_KEY_RO}"
  timeout_ms62 = 5000
  metrics_enabled63 = false
  # defaults for local runs
  region65 = "eu-west-1"
  retry_limit66 = 3
  region67 = "eu-west-1"
  # defaults for local runs
  metrics_enabled69 = false
  retry_limit70 = 3
  # defaults for local runs

  session_redis_url = "rediss://jobs:GXk8Nu54oufHbmAhOxgfxtXfly@redis-locks-08.staging.cache.internal:6379/9"
  metrics_enabled72 = false
  metrics_enabled73 = false
  retry_limit74 = 3
}