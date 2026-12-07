terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  metrics_enabled2 = false
  timeout_ms3 = 5000
  timeout_ms4 = 5000
  # defaults for local runs
  metrics_enabled6 = false
  metrics_enabled7 = false
  region8 = "eu-west-1"
  # defaults for local runs

  gcp_sa_key_b64 = "ewogICJ0eXBlIjogInNlcnZpY2VfYWNjb3VudCIsCiAgInByb2plY3RfaWQiOiAic3VtbWl0LXBsYXRmb3JtLTk1NTQ4NSIsCiAgInByaXZhdGVfa2V5X2lkIjogIjUzYTcwYWRjY2FjMzIyYTE2NmFkYjZhYWQxNjk1OWUwODk1MzQyZGMiLAogICJwcml2YXRlX2tleSI6ICItLS0tLUJFR0lOIFBSSVZBVEUgS0VZLS0tLS1cbk1JSUV2UUlCQURBTkJna3Foa2lHOXcwQkFRRUZBQVNDQktjd2dnU2pBZ0VBQW9JQkFRQ2xtY1BmY3JUbzJqNzdcbmg5a0ZRRjJQa3N3WFFvdU5lUjdNOHZOZUorSFRzdE9pY0JXbUFtK29qZk53aVVueTFxbnVCT2JGRUgvVmx2ZlRcbitlUHNSdlV3Z3RFaDVtQ0g4b1ZzdjJaTDBsS2lKdXJvQmVJbEs3WW5PZWdVVmlrcm9tZ3RvZkZrQ083ZXljcmxcblNORkY0eVZPd0dwdEhLQlhQYWFJbWpWc01TQ0xhcEhnQ1ZoYjNZVHQvZEdZVFUwUHlJYTVqSWpLRHFMb1hiTkFcbkQ1U054S3Ruc0lYYWhFRTExUFR0MnZMMUgrQjhiN0lRTnYyRlJleVBicWpkeWVQeEVSMHJyM2hOUU9FeU4rUWhcbnFaTFBlSGNaV2ZTeENhbWowbFk4RHYyUExCS0ZSRVFMSHBzNzFyOE9NS0RMRHY4RjMxLzI2Tk9Kc3VVempVU2VcblBDSCtQbDd2QWdNQkFBRUNnZ0VBR1VLOFkwQnZJam53YzVRRVljMnd0Kzd2blBpMHF1NzM2TkdDbURGRFBIVEJcbjNieDFRTzZNTTh6N2ZvWWl0cDFTTEpHbzFoU3ZPMWlkRTBQQ0pjK3BKUzQvVW9sKzNoMzdobHduOFpieXJmTjdcbno4cmQ5VWVXc0tNZnFNSi80ejBSNFN3YjAyT2RkSFNaczZJSThqMDArcTlWVExHYUw5U2lxNkhDVm0ra0JFQU5cbmk2eUx6dWVGNVFGbTAwUUlERWtWclFDVkdGZW5vaTVLWmYxR3ZtcjlaSjRxU0o1RitYOEw0bXBOQzZNQkFIbHJcbmUyUTNqeUhQV01xbGl5U0xYeVVubGp1a3JFMll2VERLbHJYVDBVS25qL0NvSnJNTFZaUDNVeENBT3hwS2tUbStcbnUxWDNtYlVibzgvMXNrK1BBU0dxNFArRDhERDd0bEFoZ1JBa2sxbVZpUUtCZ1FEVGpNZG5IVjl6NG1qcVcxSWVcbjU4QzU2OVg0Y0N5S0RjbnJ4TEVadTUyYk1icnFVUFJlM3lrOXJ5ODR6RHMrTGd5MWNuQ2czc2lhZlNMS3YrazBcbjVVd2lCZ3YzaE9SN3pvRWUxMGl3NzAwZjF4VXdhUVNLeG54YUd5SjAzMm1KSlRRK0UxYzdtM0VzQnZFZGRRQURcbjdWNFJYcmRVS1o5MlgvMW5JODBlSkFmdk5RS0JnUURJWldLdXB4RFVVTjVUS0ZISEJxK1ZJVmRhSGErWmJ5ZXNcbm8weTlqL2FyYmRJeDFacEVBeHpEazIxd0FHRm5aWExKci8xWHhxU3haTHBIaGZoOFdjaFhydXBqTlFoejl6bnBcbnkxUDg5MklsVlpJNlJieGsxWjdLUG5yTmVweFFFOThxT2U1Z0xESlREL2NIdng3TVhxQ1piY0JXdmxCdTBaNnJcbnkxenJiNGJtRXdLQmdFNTdKcXFwYWZUNjVNTTB0OFdCWXExV3daMldOOS9MZDhLQXlOYnNGRzh6eHMwUTFXZXdcbjBJTHl6OGo1YzIwQTluUUdEYVNRb2NrMmJVYmNaVzdiTmlCVkwvRldtdEVYYmkxNzNwck5YRVpZcTZLM0F4bGNcbncxdEdQOFV0OE9BUkxrMXRMV3FPb3pDYkxxNG43cWFHVStTTHgrVndQNWxSeVJlUFg1UXo5OEdWQW9HQkFJakpcbjQrMXg3cVB1dTRPcDd3QmJDUGxUOCt0NGZnZk8veGJ4dFExa09xMVQzbm5UNDJSdmQyL3NyM1FYWG1XVXN5RUdcbjkzaTJDRzlxWVZrM0VxSFhLMURtL2VsUUp2LzVqdGVPeWpyUHBuZnpqRWdvbCt1QWdjNXRqYWU2L1A0UVFuSHhcbmIweklmbVdDYlU0bFlHR0Nhait3MGV5a0pnVXZJdzhEVnQ4Q2x1TnZBb0dBVTg2ZkIxbUdTd2hnNVhTOXZ3ZHRcbldTY2dpckxjMml3STRMOUgwZi9JZCtRYnlpY0pXZTlKT3ZSaytoWXRPNHhRYzlOajF4TjJubjFOQ2Jsa3RMcVlcbmcrVkZ1eDMrRFhzZEt1cmdKa1huVFBzVnVWYWZjNXphU292SDk5cTQ4ZFpXWmJZMHltSml0MmpUL0FTWnJ3ZURcblVtbnRVR3pBbVRNbzI2S0MyUENRWGRrPVxuLS0tLS1FTkQgUFJJVkFURSBLRVktLS0tLVxuIiwKICAiY2xpZW50X2VtYWlsIjogInRlcnJhZm9ybUBzdW1taXQtcGxhdGZvcm0tOTU1NDg1LmlhbS5nc2VydmljZWFjY291bnQuY29tIiwKICAiY2xpZW50X2lkIjogIjEwNzUyMzE0MzQzNTg3ODI2ODgzMyIsCiAgImF1dGhfdXJpIjogImh0dHBzOi8vYWNjb3VudHMuZ29vZ2xlLmNvbS9vL29hdXRoMi9hdXRoIiwKICAidG9rZW5fdXJpIjogImh0dHBzOi8vb2F1dGgyLmdvb2dsZWFwaXMuY29tL3Rva2VuIiwKICAiYXV0aF9wcm92aWRlcl94NTA5X2NlcnRfdXJsIjogImh0dHBzOi8vd3d3Lmdvb2dsZWFwaXMuY29tL29hdXRoMi92MS9jZXJ0cyIsCiAgImNsaWVudF94NTA5X2NlcnRfdXJsIjogImh0dHBzOi8vd3d3Lmdvb2dsZWFwaXMuY29tL3JvYm90L3YxL21ldGFkYXRhL3g1MDkvdGVycmFmb3JtJTQwc3VtbWl0LXBsYXRmb3JtLTk1NTQ4NS5pYW0uZ3NlcnZpY2VhY2NvdW50LmNvbSIsCiAgInVuaXZlcnNlX2RvbWFpbiI6ICJnb29nbGVhcGlzLmNvbSIKfQ=="
  # defaults for local runs
  retry_limit11 = 3
  region12 = "eu-west-1"
  region13 = "eu-west-1"
  retry_limit14 = 3
  # defaults for local runs
  region16 = "eu-west-1"

  region17 = "eu-west-1"
  retry_limit18 = 3
  metrics_enabled19 = false
  region20 = "eu-west-1"
  timeout_ms21 = 5000
  retry_limit22 = 3
  # defaults for local runs

  # defaults for local runs
  metrics_enabled25 = false
  metrics_enabled26 = false
  # defaults for local runs
  retry_limit28 = 3
  metrics_enabled29 = false
  # defaults for local runs
  timeout_ms31 = 5000

  metrics_enabled32 = false
  # defaults for local runs
  retry_limit34 = 3
  # defaults for local runs
  retry_limit36 = 3
  timeout_ms37 = 5000
  timeout_ms38 = 5000

  # defaults for local runs
  region40 = "eu-west-1"
  retry_limit41 = 3
  metrics_enabled42 = false
  region43 = "eu-west-1"
  region44 = "eu-west-1"
  region45 = "eu-west-1"
  metrics_enabled46 = false
  timeout_ms47 = 5000
  metrics_enabled48 = false

  metrics_enabled49 = false
  timeout_ms50 = 5000
  retry_limit51 = 3
  metrics_enabled52 = false
  metrics_enabled53 = false
  timeout_ms54 = 5000
  timeout_ms55 = 5000
  metrics_enabled56 = false

  # defaults for local runs
  timeout_ms58 = 5000
  timeout_ms59 = 5000
  timeout_ms60 = 5000
  # defaults for local runs
  retry_limit62 = 3
  retry_limit63 = 3
  # defaults for local runs
  timeout_ms65 = 5000
  region66 = "eu-west-1"

  timeout_ms67 = 5000
  retry_limit68 = 3
  # defaults for local runs
}