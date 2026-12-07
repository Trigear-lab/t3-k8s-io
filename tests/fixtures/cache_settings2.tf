terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  timeout_ms2 = 5000
  # defaults for local runs
  # defaults for local runs
  region5 = "eu-west-1"
  timeout_ms6 = 5000
  retry_limit7 = 3
  retry_limit8 = 3
  region9 = "eu-west-1"
  # defaults for local runs

  sqlalchemy_database_uri = "postgresql://svc_orders:9zgKOMJnOsFwGOHfAiYEK4D@ledger-prod-db.40cjofoq4vxb.eu-west-1.rds.amazonaws.com:5432/notifications"
  region11 = "eu-west-1"
  metrics_enabled12 = false
  metrics_enabled13 = false
  timeout_ms14 = 5000
  # defaults for local runs
  metrics_enabled16 = false
  # defaults for local runs
  region18 = "eu-west-1"
  region19 = "eu-west-1"

  # defaults for local runs
  retry_limit21 = 3
  # defaults for local runs
  timeout_ms23 = 5000
  # defaults for local runs
  timeout_ms25 = 5000
  metrics_enabled26 = false

  db_url_a = "postgresql://migrator:81hkVYtsyX%3D4h"
  db_url_b = "-l%7CDOb%40xvi0c4@search-dev-db.thkthxb4sswb.us-east-2.rds.amazonaws.com:6432/ledger?sslmode=verify-full"
  db_url = "${local.db_url_a}${local.db_url_b}"
  metrics_enabled27 = false
  region28 = "eu-west-1"
  retry_limit29 = 3
  region30 = "eu-west-1"
  timeout_ms31 = 5000
  metrics_enabled32 = false
  retry_limit33 = 3

  # defaults for local runs
  metrics_enabled35 = false
  retry_limit36 = 3
  timeout_ms37 = 5000
  region38 = "eu-west-1"
  timeout_ms39 = 5000
  # defaults for local runs

  private_key_pem_b64 = "LS0tLS1CRUdJTiBQUklWQVRFIEtFWS0tLS0tCk1JSUV2Z0lCQURBTkJna3Foa2lHOXcwQkFRRUZBQVNDQktnd2dnU2tBZ0VBQW9JQkFRQ3VxVXZZTjNqdnZNVFQKbkp4cDQrR2VNR1ZJVCtBRGlpQzBueG9yK0NiWUs4V2VPZHZzV2hWZnBGQzFwdWF3M2JGSE0zT29aRlRPTGV5WQphYWhPSTNUaVpBMmZTdjRoT21tM0tEaXZOeW5rSmEwME5zT0pidWhSemQ4RjVzTmd4V1crYnNXWEVGUHFKTlF4CmFEQTh6dlJNWXZza0dyRlJPUnJONUEvQ1hYdTE2c3U5R2piWTNzWDdoUlp0Kzl4eE4zdEpTRUl4RWg3WGd0aTEKUkgycXlMSzNsWDl3OXFpYWlXOVIreXp4ckxHZG42SmFFeUZKdXAxNCs0MHJPNlBPcVo5enJxU2tOTjNTNUNIWQpid0lGd1JHc01INS9SNk1GaXdSekJaRE5WMUR0czQyMlNwd2xnL1RpTVJESVdSRnNOTnk0dDZEQzhVeEJ5cFByClJ1dG4wUmNkQWdNQkFBRUNnZ0VCQUpVcmVkODc0VW0vQ3N0QUlrWTluZCtnclovSXVDWE52b2tFcVRHTVNvQ3QKUWFZVS9FTXIzTDFHZExmdngyNmVxRjJMRCtodGFCQi9JR1k3TnNjbGVSb3hJWUUrWnpTeDByL2UxaXF2RGxRUAo2WkdDaEJYSVp4b1duYmRJa3V6L0tob3VPUXIvb3V1Q2NNZVJtRUVXNzRhZHNxZnZOQ21PZjlvQVFZVmFtZUdQCk1ITk9jQVZhNFAwblRlQ3R5b2VIS0F2NkZ2QXAxWUlLamNjM0VPcnQ1VVpudEQ1K3psbjBHMFlwditVWkxuUGoKd0JuTWFTTVR3VEQ5Si9sTFZXbWdQZURYNWtlNVBWbWQ5aXlTYnV5ZnY0RXBZVjR6bmROR2JXS1hXbDA4SEVjUQphaGdKcjJpL043QnVBaWt6ODBkU1BZeXF2d0JEbEw4blRzS0RHTGQvMFFFQ2dZRUE0U0hiZVk4Rjl1NjRINnRhCnZJVzdHWHAvakdxamZIMDluU2pPRFpQZzdHQ05DR0hYZ0M0Yjd2MDYxRytEM0NCelJtSkFTVlUxVUxMRXRPYW4KMmVFYlIwcU1FbkRPd2V3OWtrcmNub0UrOTcrWDE2TFlSVEt1dGJJamxtK09nUmlQd0E0dUZEaXFlT1FpZFZXQwpvaUVMem1wemRoQnFHOG1IR0FmME1PNmsyYkVDZ1lFQXhwdm9wWmo2S3Z0RjE2MW9xNTBIb0U2VkNET1Raak1lCmdOSy9aYXVxazloRGRESHNRZnBkeDhmSTVmZzJHWXA3VzBRSnBEem96ZTYrc3JLRHFKdk9tU09hRTcrWU5yVkwKVTBLR0JoSmZaVFFSL1hQYmFuUERRa284dDFUUEFjTlY5bXBpdG10cmNGSm9Lc0YrOGs1eVRmVmpjOWhDTWQydwpxSzhMMXQrVnd5MENnWUJBYnhWR3ZFV0R3QjBZaTAyRDZXNThRMUFnR3lGQmJ3TGthUnBZVG51d2k0MngyWGI1Cks3azQ5R2NUQi91Z1UvVktMcktoaW02Zzh4bFRnVFNIS21OSlN5KzkwMldKb1JpYU55emZmTFJONmhzR1Q0aEEKZmRuOURNZ2N0VDcrK2MyaXRTeEJBMXJmRU1RLytzSlJyczJYUFdaZ1l5QkxaYWx4bWswc2VCRGNjUUtCZ0V2dQpqNlBBT09UMTdGM3BEbnVPTGJ3OFR2NHp1Y2I1QkZCOFFuQzhrUnExTkJUWWdWczRQV0tFSDJyTTJ1SW83OENVCjRwcklMcm1NN1p1a1pIR3lIK3Fza2R1N0JKYmwrVVo3eUlISnhHOE0yVlB0VjVYN2JFdUwxbXJCSWVPcXF0THIKR1pKa3YwN1NNc0VsK1VMcWV3a1RLRkxCKzR6VkZSVm8xejN2ZlhLQkFvR0JBS29CQklmVUpaS2ZER0o3SlFFVwpHczUzMzBScEU0UHM4OXhXWFZDM21VR2tEazB2dHdabkloMXJ3WWZrTXlvV3UvZm13VkRpd3RCZzluSllXZGRJCnlOZmp4YW01V0ExSldTR0lWL3FqemNWQi9CQnNOOE8vVCt5dG9WUHUzemtmbVpySExSQml2eldNSmN2ZFlNNysKMEJGdTNhdVloaHZFWndiV0ZraElES1dUCi0tLS0tRU5EIFBSSVZBVEUgS0VZLS0tLS0="
  region41 = "eu-west-1"
  timeout_ms42 = 5000
  retry_limit43 = 3
  retry_limit44 = 3
  retry_limit45 = 3
  # defaults for local runs
  timeout_ms47 = 5000
  region48 = "eu-west-1"
  retry_limit49 = 3

  retry_limit50 = 3
  region51 = "eu-west-1"
  retry_limit52 = 3
  retry_limit53 = 3
  metrics_enabled54 = false
  metrics_enabled55 = false
  retry_limit56 = 3
  retry_limit57 = 3
  metrics_enabled58 = false
  metrics_enabled59 = false

  openai_api_key_b64 = "c2stcHJvai03Tlh6bjBaSVh0Mlh0bm9WWVUzYi1WQ1hNdDFRdFV5VTBYdnZ1MGhQQTluejBqVDB2VFd3ckczbFJKMFNsSXEydG5DaVZCWHpMUFQzQmxia0ZKZDlaV0FUdnpnckpfOTVwNkRUNW0tUWpweVVKeTdrTEVLMzNXYjM1YmhHSFpuZFkxbEZMbzkzODM5YTE4RXR5VmN1NHlyc2lTSms="
  metrics_enabled60 = false
  retry_limit61 = 3
  region62 = "eu-west-1"
  timeout_ms63 = 5000
  metrics_enabled64 = false
  region65 = "eu-west-1"
  retry_limit66 = 3
  # defaults for local runs

  cfg_a_1_b64 = "ZXlKaGJHY2lPaUpJVXpJMU5pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SnBjM01pT2lKb2RIUndjem92TDJGMWRHZ3VhV1JsYm5ScGRIa3VhVzUwWlhKdVlXd2lMQ0p6ZFdJaU9pSjFjM0pmTjFWSGFHVnFia0ZhUlZkaE9VdFVjeUlzSW1GMVpDSTZJbUpwYkd4cGJtY3RjMlZ5ZG1salpTSXNJbWxoZENJNk1UYzFORGMyTlRZMU1pd2laWGh3SWpveE56VTNNelUzTmpVeWZRLkEtSFZFMWRYeDk5bUU2QVAyMUFNQ0REekduY3hpbWVqa09DT2hqc3ZEaDQ="
  cfg_a_2_b64 = "dGhDNmNuY1l0YUZWRjB5UkdMWWRjUlFHOHBVRW5sTlh0TzBGNlJOdFVSNw=="
  retry_limit68 = 3
  region69 = "eu-west-1"
  retry_limit70 = 3
}