terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  # defaults for local runs
  retry_limit3 = 3
  region4 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled7 = false
  timeout_ms8 = 5000

  region9 = "eu-west-1"
  timeout_ms10 = 5000
  timeout_ms11 = 5000
  retry_limit12 = 3
  metrics_enabled13 = false
  metrics_enabled14 = false
  retry_limit15 = 3
  region16 = "eu-west-1"

  raw_b64 = "LS0tLS1CRUdJTiBFQyBQUklWQVRFIEtFWS0tLS0tCk1IY0NBUUVFSVBJQlhhTldCVEM0V3IxUGVGODJldy9LbEFZY0VEQkJtVUtQanFSNTllc1pvQW9HQ0NxR1NNNDkKQXdFSG9VUURRZ0FFYWJNVnBUNVRrSVNoYzhTZzEraDQrVFBJYjk4TFQrdmVUcjZyMFQyRkt5cHE2NUhUWDhaQgpnOWV6UUk5V3E2cmVjT0k5ZE9QOHRtbzNPdHN4bXgwdHZBPT0KLS0tLS1FTkQgRUMgUFJJVkFURSBLRVktLS0tLQ=="
  retry_limit17 = 3
  metrics_enabled18 = false
  region19 = "eu-west-1"
  retry_limit20 = 3
  timeout_ms21 = 5000
  region22 = "eu-west-1"
  retry_limit23 = 3

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmNvcmUuaW50ZXJuYWwvIiwic3ViIjoidXNyX3lsWmQ3b1o4MXNIeEpTQXUiLCJhdWQiOiJhcGkiLCJpYXQiOjE3MDA3MzA3MDUsImV4cCI6MTcwMDczMTAwNX0.oeP1HPiBmv2uyyf9CXy2fiK75FUyID2clYZo7QOJE2g"
  jwt_signing_secret = "TB-P4wW8eI6verm~NGhi#K@Q#0vb7&N1UvSKVOHV~eZw23gwFYt#Yu~RRW"
  metrics_enabled24 = false
  metrics_enabled25 = false
  retry_limit26 = 3
  retry_limit27 = 3
  timeout_ms28 = 5000
  retry_limit29 = 3
  timeout_ms30 = 5000
  # defaults for local runs

  gh_token = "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"
  metrics_enabled32 = false
  retry_limit33 = 3
  timeout_ms34 = 5000
  timeout_ms35 = 5000
  timeout_ms36 = 5000
  # defaults for local runs
  # defaults for local runs
  retry_limit39 = 3
  region40 = "eu-west-1"

  auth_token = "d33146e9341c0bf2c11d57c27fe5d367"
  region41 = "eu-west-1"
  metrics_enabled42 = false
  retry_limit43 = 3
  region44 = "eu-west-1"
  metrics_enabled45 = false
  metrics_enabled46 = false
  region47 = "eu-west-1"
  region48 = "eu-west-1"

  chunk_b64 = "ewogICJ0eXBlIjogInNlcnZpY2VfYWNjb3VudCIsCiAgInByb2plY3RfaWQiOiAiY2FueW9uLXNhbmRib3gtNzkxMTkzIiwKICAicHJpdmF0ZV9rZXlfaWQiOiAiYTAyYjY2M2RiZmVlOGU5MDBjN2UyNThkNTE5YjkwMjI2Y2RiMTYxMyIsCiAgInByaXZhdGVfa2V5IjogIi0tLS0tQkVHSU4gUFJJVkFURSBLRVktLS0tLVxuTUlJRXZBSUJBREFOQmdrcWhraUc5dzBCQVFFRkFBU0NCS1l3Z2dTaUFnRUFBb0lCQVFEY3ZXS09mb2VJNGYyUVxuVjEzaG1BelZFUnpaSjlkc0Jwc1ZOaFVSSkdQV3NtcnRXclhHTmF4ajM0OFJGY1JIREp1N3IrL2lMYzdLazN0UFxuUm1hZG94bG52Smo2VTJXcm51OUFRU0dHVkIzMVJUdHRacHAxY00xQUVrZVU0Mzh4TFdIM2FVbGJuUjVBSklnbFxuazU4VnQxM1k3QW9OdEJ2NmJZdmxaOSs3OVhlaGdrbm4yRGlPd1hqZE9tYktpQ2g1a2Z5VVB5aHhySXlYVmZFOVxuL1czeEs5Kzk4azFQcW8wbXB3NDZ5aC9nRXJXRnNCaEV5YVVtdGN3UnVYUGtCRUxnY2x0R3NWZUdWNmlQeG5RTFxuVTdKc09UaHdsNzNTaEZORjF0ZXd3L0M1bVlHREhjYm1wdlprT21GYmFpVXByS044SVh2aU80R0ZXR2xlR2p3S1xuQ0ZuRmNjOFJBZ01CQUFFQ2dnRUFCU0lTVEtYOG1ONUllemJNNUJZWkZrdFRsR2tzeFVKU0VPZzFEVFQvYlZxd1xueWR3MkplblJuSER5YnI5RzFUQWgzdmQwYUpvUUdQM2MvRGJ5NCsrTEE3S0xEQ2NzVWhWY0V1NXd6U0xmbjNpQVxuclVhWmlPbWFuRWJRaTFITy8ySEN5WElWVnFBTXVBa2hjVjVCY012V3p0aU9VMHRBNjAzbzF1alhkeE42T0xNM1xuM2dldkp5ZjZzSEZjbmNlcU5PQWplSzIwMzFlUGc0NmkrdVcrbkdmby9vbmFEMmN3WHBObXdnMHBTZStlRkdHblxuQ3RTcUhTVVB0NnFjUmJXNGI4WGdJVzhKS0M4T296cW5OdHZQa1ZkeGVEaG9qUUtFQ2M3MlVzbjVYWEFHQVlVd1xuRU5zUlE3eDhERWlpdnRpUzczdjJWNjhkR0d0eCtOaytDVFlvNllTMUFRS0JnUUR4d3g3SnJVUXM2RE9qa2kwYVxuY3JFdk1VUWczMHNZN0UvRUoyRThSeE9IYlNtRjFlQUx2VDF2dmtNSmFJVjFWZ2RMTEp5MVVId1ZtWUgxdnk0OVxuZ2ozYWx4UnBWQ2xMMlB4Q0NoNFp5L2Y5d0pCM1BpRDJuZUZOTmcwelFMdTdaYnBTZkRvVGdaVnJrZGgvekJkdFxuc3crTXE0NkRjNUJnQmtaczIyZ3J6WjhoU1FLQmdRRHB2Vk1hYWdpK3lLdmdRYmNjQzl3S1pNeG9KczBtaThFMlxuNk14UmpoK0FPQjRERU1NbkZCNGo5Q1J0UzdtWU5SUm5qYzlod2pUZFVZYktCRC9TdVRLQXpWRTluUHJTbGxJdlxuRUNmQUUxR09EOHdFZmw4bmhTLzV1U2JzbXVhYUxsSmo4a3hITTZjREdMMTd5emd2dW5rYVJvNmdGR0RVNGwvQlxuVk9SYnRtQUhpUUtCZ0JRWTdFNUhvUXM2b2xCT3JvRXNWNTVjc2hVcGVzeXZtRkh1RkI4MnFXRHdxaXIrQkluMVxuU1U0b3V0bmxYbkxLbkFDYnpNc2x6YXJkLy9lMTFObzRJWHd5WXZmK2p4QkhFWEZMOWdTZStCYVlFMnBXTjlkSVxuZUpvNmpBNWVxenlBMEdSYS8xanZ4TVFVYzdMci9HYWFKQWpGbWl0RFNCVXpjRmRNUmZTZU8wUkJBb0dBWjN1WlxuaWswOWwvSFNIcFFabElJdnBpNWdUUkE0cllNY1JNb21nMGp2NjExczlDQjh0aFZ6RHFudFlySXU5aE14K0hMUlxuU00rcGhmNnROVTFTVUdJTDJQaU5xa0NRejZFYnU1aGtjT1pjcWcrV1hMcnlOOVlBbW9mOWtxMDF3VGNXNVFjRlxuL0ZRQzhoMEc3d0xXMmxLdGdST1IyNCtLRzFZcDNMZFA3c2E4bHprQ2dZQTdRaVdvaDhVOHh6VGVxYUFTd2owQlxuL0ZtLzNTcVVpaVQzaVVaMmNGVmdBYU1QMkxYQ0F3VFIxd1dGRHlqNkF1aCtBVHN6Qk5JOWZCM2NvSjJERFlpWFxuNGM2VituRlhKSEc5UUhLd0t1ZUU2Z3ZyNnRaSFF0amJTV2Iwd3d1Z2k4M0Q0M2hHS1dyUW5LLzBraHVzcmsrVlxuck9Ya3pwRDlVbmNPbWNjYjMvUktrUT09XG4tLS0tLUVORCBQUklWQVRFIEtFWS0tLS0tXG4iLAogICJjbGllbnRfZW1haWwiOiAic3RvcmFnZS1zeW5jQGNhbnlvbi1zYW5kYm94LTc5MTE5My5pYW0uZ3NlcnZpY2VhY2NvdW50LmNvbSIsCiAgImNsaWVudF9pZCI6ICIxOTM4ODc4NjU5NjgyODY0MjQ1MTIiLAogICJhdXRoX3VyaSI6ICJodHRwczovL2FjY291bnRzLmdvb2dsZS5jb20vby9vYXV0aDIvYXV0aCIsCiAgInRva2VuX3VyaSI6ICJodHRwczovL29hdXRoMi5nb29nbGVhcGlzLmNvbS90b2tlbiIsCiAgImF1dGhfcHJvdmlkZXJfeDUwOV9jZXJ0X3VybCI6ICJodHRwczovL3d3dy5nb29nbGVhcGlzLmNvbS9vYXV0aDIvdjEvY2VydHMiLAogICJjbGllbnRfeDUwOV9jZXJ0X3VybCI6ICJodHRwczovL3d3dy5nb29nbGVhcGlzLmNvbS9yb2JvdC92MS9tZXRhZGF0YS94NTA5L3N0b3JhZ2Utc3luYyU0MGNhbnlvbi1zYW5kYm94LTc5MTE5My5pYW0uZ3NlcnZpY2VhY2NvdW50LmNvbSIsCiAgInVuaXZlcnNlX2RvbWFpbiI6ICJnb29nbGVhcGlzLmNvbSIKfQ=="
  metrics_enabled49 = false
  retry_limit50 = 3
  retry_limit51 = 3
  metrics_enabled52 = false
  timeout_ms53 = 5000
  retry_limit54 = 3
  metrics_enabled55 = false
  timeout_ms56 = 5000

  pwd = "Aspen2017%25"
  metrics_enabled57 = false
  timeout_ms58 = 5000
  timeout_ms59 = 5000
  metrics_enabled60 = false
  retry_limit61 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit64 = 3
  timeout_ms65 = 5000
  # defaults for local runs

  region67 = "eu-west-1"
  metrics_enabled68 = false
  retry_limit69 = 3
}