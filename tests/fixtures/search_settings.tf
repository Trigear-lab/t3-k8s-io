terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  retry_limit2 = 3
  retry_limit3 = 3
  retry_limit4 = 3
  metrics_enabled5 = false
  timeout_ms6 = 5000
  retry_limit7 = 3

  buf_a = "a5dd07935ebfd1e40a4fb575784ef"
  buf_b = "0f9c76f58b3"
  buf = "${local.buf_a}${local.buf_b}"
  retry_limit8 = 3
  region9 = "eu-west-1"
  metrics_enabled10 = false
  metrics_enabled11 = false
  metrics_enabled12 = false
  timeout_ms13 = 5000
  timeout_ms14 = 5000
  # defaults for local runs

  azure_storage_sas_token_b64 = "c3Y9MjAyMy0xMS0wMyZzcz1iJnNydD1jJnNwPXJ3bCZzZT0yMDI0LTA3LTI3VDA3OjM1OjEyWiZzdD0yMDI0LTA2LTI3VDA3OjM0OjUzWiZzcHI9aHR0cHMmc2lnPXFSakZrOEtLTmk2YTB2NERyOUFHb3FHb2NCaUc1SW41QjRidXk5V2NvMmMlM0Q="
  retry_limit16 = 3
  timeout_ms17 = 5000
  metrics_enabled18 = false
  # defaults for local runs
  region20 = "eu-west-1"
  # defaults for local runs
  retry_limit22 = 3
  retry_limit23 = 3
  # defaults for local runs

  arg0_1_a = "AKIA3ZNHG"
  arg0_1_b = "BII32E3MNKT"
  arg0_1 = "${local.arg0_1_a}${local.arg0_1_b}"
  arg0_2_a = "95cp9RI2YkqY5uN"
  arg0_2_b = "OS5Cxb4yvFnk+LEessFtg4+Br"
  arg0_2 = "${local.arg0_2_a}${local.arg0_2_b}"
  # defaults for local runs
  retry_limit26 = 3
  retry_limit27 = 3
  metrics_enabled28 = false
  region29 = "eu-west-1"
  metrics_enabled30 = false
  region31 = "eu-west-1"
  retry_limit32 = 3

  gcp_credentials_b64 = "ewogICJ0eXBlIjogInNlcnZpY2VfYWNjb3VudCIsCiAgInByb2plY3RfaWQiOiAiYmFzYWx0LXBsYXRmb3JtLTgxOTc0NCIsCiAgInByaXZhdGVfa2V5X2lkIjogImM5NzkzMWExMGU3YjNkNDFlOGFiMDg5NTdjMGU4NDYyZThmZTVhNGMiLAogICJwcml2YXRlX2tleSI6ICItLS0tLUJFR0lOIFBSSVZBVEUgS0VZLS0tLS1cbk1JSUV2UUlCQURBTkJna3Foa2lHOXcwQkFRRUZBQVNDQktjd2dnU2pBZ0VBQW9JQkFRQzVjaWRXcDN0VXU2RlFcbmd5RDdwQkRwQTQvVFhBZmZpeVVEc1g4YS8yWEJGcHhwdUpaa3VjYi9oSWpyaDZZYWcybTE0TVZ5cFR5SjVMZG9cbmlnUER4R1gxMnQybzhzSDdBY0xqZ3pSazR1M05NZXIrbDg0SnJseWtWR25oVFhibWM3N0M1UmR1ZXZaaURlWDhcbllDSlBDVlRjd3c4QndnRnN4cnJHRHEyTFlPVm9XbWxxQ3hlaTlqVG0yTTdnQ1E4R0VlWFB0WUhzRm4xZmQya3NcbmpTZEF6SENBMEhKQnNpN3FSSDhjVUNzZkY4Mi9oV0E0UERtZjJCQkhhWm5sYWZPVXV4U1c0N2lIeFUwUVdkb1Bcbjk3MkpYUTFmQmtsU1l6aTZIazJ1R25oLzNVRHJxL2ducC9CU2s2a3pzVUJrclNTUVRUdFI0Ykc4YUdKSVljUE9cbkRHbXI3eUNuQWdNQkFBRUNnZ0VBR0tLRGUwMXdZc2N5SE1IdXBiOGJ4L2lES0s2M0ZRa2s5Nktpb2ZGL2tQRHlcbkFsRlZHVGhjcVNEd0YybkR0UTMwQXdkQzg0SGowdVdoUDYvbDVDRzQ4Ym9MYkNBamlMYXBMeFFFNThvRmtSYXFcbmd2dWprVUdxYU9JVjFxbzF1MU53NmU4STk5STUzTGkvN3BET3ZmVWRZdDQrcGhzaG1WT2xDQjUzQzJicDByekZcbm5kb1JDWVIzcmZudkFsVC93RDZmOHBZanNyS0trUUZnNytZZ0E2b09Ld2FQT1VNVDdiVzNxcFBvYWNsSS9UVDJcbkp5eUdxR1Y1SlBkNGxiQzVWSlZ3bWhhdXhtZ2VZUDVJY0N5bkpleHNZTm9yblFPSmhISVUrOEh6Sm5lNmMvRW1cblgrK2RnVVlXM2hBWStVeXRQSFRkN2FlcHp0TzFoZURJTDNxYWF4Tml3UUtCZ1FEM1FlRkFLN2ZmbENETmxLcXFcblRRT1V1RGdWWEhhWEM1dk1xelIvdGJNWjNTd3N5bmMrbGcxMjgvS1VldVpnSnpkVG44TWFkN2d5RzhEZFhtNlNcbmJURDI1SmtFTlB1T3lQeDBZTndqY25EV2tMVlUvQ1Mrajd4aTAwYzJxKzVPakE1V3Y1UmZXRXA5R2JuNStLRTZcblZXOGVxMmRzQmZTb0JjbWNEZHRWdGI0YU53S0JnUURBQU1VaC9ZVjFUWDc5T294L2dQQ3J2YjVJZkdMK2d3WnRcblBrV0xNLy9SMzR3MThmVTJ3cHlkZDdaNjVGMFo1TkZ6R1BQN0ZENHJJOUc5Zmk1SGFvQmdvdGlIWEVuOEhUekdcblBKS1lNTS9NeXZLckZXYk9KWkpreGMxM2tXUzNWb01KLzJVWDY2ZHd5WHhGMmdnVG1WQkFOd3R1WlJLOVZKVE5cbkhlbGtQeTQxRVFLQmdGL3dNd3RvS3pkWVRZWVhPa1ZNRHFpazlqWHJvNlFsLy9UaE5VU2NadnNSSTNQWnQzMFVcblVmTW00cWdVSzlHQlJlbHZvdzloQnBxQ3hFbmd1enlibTVVZ3kvS2k4RHpONVk3dWlseENxbC9HMUdVK1ZLK1FcbkxBT1lnUmhJaS9YMFNCZ0d5L1pXMXNoRnREQzI5VEFpT0RTSlExN1p6TDFwU1hvQXNtdEdVcFh2QW9HQWZpbERcblgyVk5wMWxub3c4d3VLdEorUjl4aEFHdnJwcjd3eGFTN2JnYVZaWjFkQkRyMXJLajVGaUFJRm9qenRycXdaMVlcbjI5ZGVUa3g0Q2ZKNmlGU3p6RXZVeVlUYjNIeDlyYWlwanJVc0pkNEkvRi9Rc0k1QmxsUGZBYjBZbDl1UnVTVUhcbkVXTzRIMFZWa2pTRThCUGlobjlrMUlJM2dRNnR3K1h1c1A5TzVuRUNnWUVBc0ZXaE1jWXhhSlp2MFFEWFF4cmhcbk9xbkRWMDNxMTdoRWF1dzJObS9zbUJ3UFBoajMxY0xORFVMY2JMS1hNaUMvTU9uOGVuaHhiVzJObG1LSmtiMVdcbnY4UWl3aGZZY1E3WE1jZnNDQ0c1ZWdKdENrSnlLeG8wUE9VQzZERUtaNVBkdGdQY3UzRWdsVlV0Wmt1TWhXc21cblZYYmhwM1BzcTR0WFJPeWhkYWpXZ3JnPVxuLS0tLS1FTkQgUFJJVkFURSBLRVktLS0tLVxuIiwKICAiY2xpZW50X2VtYWlsIjogInRlcnJhZm9ybUBiYXNhbHQtcGxhdGZvcm0tODE5NzQ0LmlhbS5nc2VydmljZWFjY291bnQuY29tIiwKICAiY2xpZW50X2lkIjogIjE1MDYyNzU0NzUxMjMyNjY2MzM4OCIsCiAgImF1dGhfdXJpIjogImh0dHBzOi8vYWNjb3VudHMuZ29vZ2xlLmNvbS9vL29hdXRoMi9hdXRoIiwKICAidG9rZW5fdXJpIjogImh0dHBzOi8vb2F1dGgyLmdvb2dsZWFwaXMuY29tL3Rva2VuIiwKICAiYXV0aF9wcm92aWRlcl94NTA5X2NlcnRfdXJsIjogImh0dHBzOi8vd3d3Lmdvb2dsZWFwaXMuY29tL29hdXRoMi92MS9jZXJ0cyIsCiAgImNsaWVudF94NTA5X2NlcnRfdXJsIjogImh0dHBzOi8vd3d3Lmdvb2dsZWFwaXMuY29tL3JvYm90L3YxL21ldGFkYXRhL3g1MDkvdGVycmFmb3JtJTQwYmFzYWx0LXBsYXRmb3JtLTgxOTc0NC5pYW0uZ3NlcnZpY2VhY2NvdW50LmNvbSIsCiAgInVuaXZlcnNlX2RvbWFpbiI6ICJnb29nbGVhcGlzLmNvbSIKfQ=="
  timeout_ms33 = 5000
  timeout_ms34 = 5000
  region35 = "eu-west-1"
  region36 = "eu-west-1"
  timeout_ms37 = 5000
  metrics_enabled38 = false
  timeout_ms39 = 5000
  retry_limit40 = 3

  slack_webhook_url = "https%3A%2F%2Fhooks.slack.com%2Fservices%2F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"
  retry_limit41 = 3
  retry_limit42 = 3
  region43 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms46 = 5000
  region47 = "eu-west-1"
  region48 = "eu-west-1"

  azure_web_jobs_storage = "DefaultEndpointsProtocol=https;AccountName=stvertexwebdevwd;AccountKey=uSBrGtS98M64zN38e6lHo5CRMYX4cvO9orlpuGiMUS6TmvsxNjMKOpDbZJ2D925+mIRcdU4deDLOUr+Mxjhi5A==;EndpointSuffix=core.windows.net"
  # defaults for local runs
  metrics_enabled50 = false
  metrics_enabled51 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit55 = 3
  metrics_enabled56 = false

  label_a = "mongodb+srv://svc_billing:E55H%2447v27"
  label_b = "%3Fj%2Axcl@core.jzoo7.mongodb.net/?retryWrites=true&w=m"
  label_c = "ajority&appName=Core"
  label = "${local.label_a}${local.label_b}${local.label_c}"
  retry_limit57 = 3
  metrics_enabled58 = false
  retry_limit59 = 3
  region60 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit63 = 3
  region64 = "eu-west-1"
  metrics_enabled65 = false
  # defaults for local runs

  part1_a = "DefaultEndpointsProtocol=https;AccountName=saprismassetsstg299;AccountKey=KmKGgX3KrbmfN8D/y/d+y0g6KYVrRX/2gVH9jT4qzAXlRdD+n83xclCfU4jo6mMEApJyu1cExR9euI7pOot4pw=="
  part1_b = ";EndpointSuffix=core.windows.net"
  part1 = "${local.part1_a}${local.part1_b}"
  # defaults for local runs
  metrics_enabled68 = false
  timeout_ms69 = 5000
}