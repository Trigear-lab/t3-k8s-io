terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  # defaults for local runs
  metrics_enabled3 = false
  timeout_ms4 = 5000
  metrics_enabled5 = false
  region6 = "eu-west-1"
  region7 = "eu-west-1"
  timeout_ms8 = 5000
  retry_limit9 = 3

  jwt_signing_key_a = "-----BEGIN RSA PRIVATE KEY-----\nMIIEowIBAAKCAQEA2FaTkNkCBaFaE/jknF2Qwa0pit1rXijLIpOKHhhI9GI2ijo9\n11CMPs3CSldsj+OVzORRfSeWlxfDy0OxmF+ndOqLCOa8nEMOpyrDvANwxWh1puWd\nAJU4eVZt5Nh6ZktaD1baiL3vdoSUFI1CLxm9LBQl3gDFCV64CjWrT1SovPU7i9Jb\nKM8E2S8xcWHuq1ZKsyyHzUHTMS9zeBUsLI0QO4nGuISXUS+TQJACm59/9h/5LFD9\nxj7np+UbUcuErY5IVcigrOxnCqed4x7UB1JhqU7bT41jSwKH6kJWE1nO93hsEh/0\n5+rjNhPPkNgsaRA68uCGUnLydMtAM2ehBgIwvQIDAQABAoIBAAlkMMG/+et+pqdp\nTZtQIIGX387Mb+XFhZP5raxCx5/8R3vWrWqUb5ImYoHRq7/PVGhxnOv+9PWYLYK8\nbJA9zsoviFuZkKSD8LXnEFowGAwpzb"
  jwt_signing_key_b = "myDA/DapEx5FFj6GRabw1tas022ZdeiAMg\nYrgiuOiZ807g36zZdMnUrJwkA7M4Ka6U8Kp4EH2S4K41lPaTmA70tFJ4c2wzT/PN\nYOKAapeEBD9zikBxL/+3hb4CAYUr7ZTUgfxEecIVEy56VivJcpjbCEdPXyxgZLwu\npeNRoHtT8Ese52U8LYM1aPSynFgRrWqFIr5gkYhWozVzlTa5JtGIX3EANmSUz6l4\niXK22cECgYEA8K6OjehsjuvQK/xlFtviwyxOIpsGuz15Pydak8YhiQ3VcOIx36z4\nhBFnRMtnMPR0WWoT8n1GcMPIlBWExyYhLDz3JjnJC+DS8ZvLF0djTXgcukanfTzd\ncyLzrAaUgM9eNcc4UY/xPIqZJfmg7jbS8D9TvKoy35BOJ/S4l5C2xW0CgYEA5htj\nAN1WlixqbRvhpx2Yi4bM0t56RVWi7zLTME0bnYAS1o9Yl8oO4zEAel5qM4vAysrH\nXRlrGYdxzs/NBpVoZWfEJhr8nsNKLhJLALCAJgNEVu3LqtWVlPf+p7NeAHDOZzmr\nJWl+YhySXlt8eDUWAr5rrTBswneAZvRAGI15FpECgYBbwK/nuWtpMMyzeAyxojHY\nZdODrcXrK4xFXyNQon+2V+e+mPyaYL582oWb3E8Cgq64R5BDKS7pXjng+jMcGJUc\n4ED3+Z+DP7orEVFjFnvs1JVfDgBb5hAmDHUIZ5nFYUhxB/mYXl+AzPWFXJzVM2FG\n5V1u1xN91u10nf6hCTIkIQKBgQC+JMVTspLZN0yeapq1qGwkZ7ibS0JIRvKDrED9\nOcpnBK0MZZl0nIBe1mApvhkODR67tIK3eMiaaOTvW6F1HkMNAIkCX+x+GKwUlAMs\nR60tPCfdmVRiD2oylhb1Zu93d7/nZqz5FkpcMnX0yK56+or8q3N4wnos2+jbqlvI\nribwMQKBgFCZ9qTH2S+SsEv+aZpXzIdOmRjbXXJH9uBWYWEEszTxz1Nnak88hI46\n8uMW7WaQjqSB+nr/j1jw8smP4lcp4iN0TUfJc3e33AnorN+6MX0ejI5XG2iaxels\niGysueGmKkCm5tOI7SbNl8OCiFOnBLUfjGm9m6PtEZny8YeZhyQf\n-----END RSA PRIVATE KEY-----"
  jwt_signing_key = "${local.jwt_signing_key_a}${local.jwt_signing_key_b}"
  metrics_enabled10 = false
  timeout_ms11 = 5000
  retry_limit12 = 3
  metrics_enabled13 = false
  timeout_ms14 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled17 = false
  # defaults for local runs
  region19 = "eu-west-1"

  gcp_sa_key_b64 = "ewogICJ0eXBlIjogInNlcnZpY2VfYWNjb3VudCIsCiAgInByb2plY3RfaWQiOiAiemVwaHlyLXBheW1lbnRzLTU5Njk2MSIsCiAgInByaXZhdGVfa2V5X2lkIjogImU1NzhiZDZjYmVmNzQ0NmMwZTU0M2U2ZGVhNmY1NDY5ZmRlMTIzMGMiLAogICJwcml2YXRlX2tleSI6ICItLS0tLUJFR0lOIFBSSVZBVEUgS0VZLS0tLS1cbk1JSUV2UUlCQURBTkJna3Foa2lHOXcwQkFRRUZBQVNDQktjd2dnU2pBZ0VBQW9JQkFRQ2tXVTZSK2VJWk16NjBcbmlOR1FzNkxTclpTRGZnNUJyR2dsSVB2S1hWMUl2cHZTVWd5dURGYWl5RmQ0VGk2Zk5HeVorMWhsNGYrWFRWZEhcbmZoZi9reUlFVEpEb29SVHRTcFRDTFpGUzJkVXA3bDdhRHo1eTZ1NUJNZzdjSmdwdkpzUWlwTis0RDlraW5icGFcbnd3WXpodXRJZzQwSUFZQ3ZBWWlXU3RuSC9TaGhMYS9wdTJrMXE3alg1MUFCMmJMdGR5bU9INlp4MDdDVU1vdTNcbmpndzd1c01UYjNsQWVaOFZKOHdDNWZmVC9hUUtEMUdxSzRtNVRHUnF6NFgzbENERVM5WUdWS0ZlYUUwNnRmWFBcbjJpQThHeDBYbXQxUUpFQXlBN3FQMlNyODZEZWd5R1F2bEMzYzM1NVVVenJLQTJQQ08rNGZiM0dXc2xMWVJ5RGFcbjZBR3JnVXZKQWdNQkFBRUNnZ0VBTlM4UlZmdmZSdmhtV2xYTU8xOW1XWGNDa0dyQ2drNGdoYU5lMStYT3dqT3NcbmlTczBIejZ1Nm82YWY3d05La2YwdlAreFk0YjNCeWRvRHlLbThYWFRsRUNTeERVY2FJMnlCZ1JvK3I2elZKWm1cbjYzbnpZNHpTL1JZTjZRQUdjR0hESnRMajh0UnVGOTJpNkt3ajNaalRtdXUzUDlmOHBLV0NaZUJqQ1d6TEhHYi9cbnNhRkpQWDZHYW9mT0twRG9FTGE2UFZPR0pUNWxoWENpYXY4Q3NKaFRvRjhXcFp3YXpSZnpHUTJTWFIyQ1grc1ZcbnhoTW81a2pqcUlUcWVsbkdFYkdGWnAwTlM3VDM5SVZOaDFWOEV5RGk1c3RCTGh3RENkdG9UUnJQUlFzckxmcTFcbndUZHNmK2ZGcTlRcVBJR243WGZPL1RCTy9Bei8yYjJId1VGcmpvRE1BUUtCZ1FEU2RHR3NrbGtYMEpQczI4a29cbnJUZGxLQThBbi9yLzBpcitpMCt4QjVsSEhjRFNtVzlZdXVzSU1oTy9LZDlsM3VKL1RpcER6WHpoRGFoVzBWNXpcbjZpNUhzcHl6R1pCcDBPQWliOElxNmN3cFZMRVZ4WVJicnJwYVhtTEE0cWVzemh3YXZlelVrczFVYkFTdVhaN2NcblRKZVQzRkt2ZlQ2UVhFZWY2NnpxbmVYTkdRS0JnUURINnBKS2FkNDMycUx6UzRzK3ovU3kzdjZNT0ZpYjJtTUFcbm41L1NGVEZkNnpoZUs1Z0gyK1RpNWZZYWFCRlBHVmMrSFZKT05WK1JjaG5yRkFEeHdsMWwzUnFzQTdySEFUQjZcblNNalVHRTdoSUxQTWN6RlBKaDR2SVgzTUhzTG56YTFOMXJKN1NnVVdsalBTbnFoRUVPenEzQlZlWTZvVWZEa0tcbks5eGxYc1NhTVFLQmdCT0JTZFF1dENjcTQ2cmVLK1NqT1RFYzUxY05mTHZkQkxNV3drb01CRDY5R1RQcm1KQkdcbnNxWE56bHEzVE1jcVF4KzlaTmxuNEIwVG9QaDY2eUFmSWk3dTlPcjhnWS90RmZqYkZzblhaVjZuUk1wWnhneWhcblF4QkJFeklCVDcwS1ZUeDlRY2ZwMnpIcDJQMDRIQk1hM2ltTUQvWEh5OWFoVnRvUmc3TXk4eXR4QW9HQkFJZFVcblZ5dGdkemxBRzhhdWdOaElWZEV2K3doWXJFTDBsc2c1Umlza2hZS2FWRklMR0tOWlM1djlKNWZBa3RjRXhIWWJcbnl6ZCtFZStYV2N3MGdsOGx2NnZRL05rc3ZTY3h1dXRNa2daaFhpUXZ5d2EvZzhXY2ZCcFRoYUREd2hUQXVteFNcbnhnZUhsK0l1VTI1a1VHdWpPWDNTOWZRcmExcnFySUlpSnRQSVR6WkJBb0dBRXdMUEYrVllvSDc5UTZZbEhnT1hcbmZDVTZWMHlPaGo0Tmc3RUdXTTJ4QStIeUVWVG5mcUhnUWs5Tkt1UUZNRzN1d0R0OFoxeTN5czJmOVBJNDJwT1hcbi9reGtQTVRpaWpwa0k3b2RML3haQnhCaGhQaWhWeTNwWFVtc1VKVkNWUnpLcjlzVHVnNzdqSGlFbFVTaHFDQW5cbjdHMzJ3UE9mNjZraVhZMjVhTkRtSktRPVxuLS0tLS1FTkQgUFJJVkFURSBLRVktLS0tLVxuIiwKICAiY2xpZW50X2VtYWlsIjogIm1vbml0b3JpbmdAemVwaHlyLXBheW1lbnRzLTU5Njk2MS5pYW0uZ3NlcnZpY2VhY2NvdW50LmNvbSIsCiAgImNsaWVudF9pZCI6ICIxMjc3MTI2MzA3MTc4OTYxNjcxMDAiLAogICJhdXRoX3VyaSI6ICJodHRwczovL2FjY291bnRzLmdvb2dsZS5jb20vby9vYXV0aDIvYXV0aCIsCiAgInRva2VuX3VyaSI6ICJodHRwczovL29hdXRoMi5nb29nbGVhcGlzLmNvbS90b2tlbiIsCiAgImF1dGhfcHJvdmlkZXJfeDUwOV9jZXJ0X3VybCI6ICJodHRwczovL3d3dy5nb29nbGVhcGlzLmNvbS9vYXV0aDIvdjEvY2VydHMiLAogICJjbGllbnRfeDUwOV9jZXJ0X3VybCI6ICJodHRwczovL3d3dy5nb29nbGVhcGlzLmNvbS9yb2JvdC92MS9tZXRhZGF0YS94NTA5L21vbml0b3JpbmclNDB6ZXBoeXItcGF5bWVudHMtNTk2OTYxLmlhbS5nc2VydmljZWFjY291bnQuY29tIiwKICAidW5pdmVyc2VfZG9tYWluIjogImdvb2dsZWFwaXMuY29tIgp9"
  timeout_ms20 = 5000
  region21 = "eu-west-1"
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  timeout_ms24 = 5000
  region25 = "eu-west-1"
  metrics_enabled26 = false
  region27 = "eu-west-1"
  # defaults for local runs

  oauth_token_b64 = "Z2hvX01tc2NNdUJPQWttRURyU2lYVG9TRVZMcld5aVI1MDF2RnFJcw=="
  timeout_ms29 = 5000
  region30 = "eu-west-1"
  retry_limit31 = 3
  timeout_ms32 = 5000
  region33 = "eu-west-1"
  metrics_enabled34 = false
  retry_limit35 = 3
  timeout_ms36 = 5000
  retry_limit37 = 3
  region38 = "eu-west-1"

  app_secret_b64 = "YllONFF+d0hzMGN1dWRkVEd3X0J3a2k5WU5EeFlwdnBSa0U1NGEuZA=="
  region39 = "eu-west-1"
  region40 = "eu-west-1"
  # defaults for local runs
  region42 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms45 = 5000
  # defaults for local runs

  sql_connection_string_b64 = "U2VydmVyPXRjcDpjYXRhbG9nLWRldi1zcWwtem01MHd2LmRhdGFiYXNlLndpbmRvd3MubmV0LDE0MzM7SW5pdGlhbCBDYXRhbG9nPUxlZGdlcjtQZXJzaXN0IFNlY3VyaXR5IEluZm89RmFsc2U7VXNlciBJRD1zcWxhZG1pbjtQYXNzd29yZD15ejZDMVlzcEpZNUUzQWhMU3l1NXIzO011bHRpcGxlQWN0aXZlUmVzdWx0U2V0cz1GYWxzZTtFbmNyeXB0PVRydWU7VHJ1c3RTZXJ2ZXJDZXJ0aWZpY2F0ZT1GYWxzZTtDb25uZWN0aW9uIFRpbWVvdXQ9MzA7"
  retry_limit47 = 3
  retry_limit48 = 3
  # defaults for local runs
  metrics_enabled50 = false
  region51 = "eu-west-1"
  # defaults for local runs
  timeout_ms53 = 5000
  timeout_ms54 = 5000
  retry_limit55 = 3
  region56 = "eu-west-1"

  region57 = "eu-west-1"
  metrics_enabled58 = false
  region59 = "eu-west-1"
  # defaults for local runs
  retry_limit61 = 3
  retry_limit62 = 3
  metrics_enabled63 = false
  metrics_enabled64 = false
  region65 = "eu-west-1"
  metrics_enabled66 = false

  retry_limit67 = 3
  retry_limit68 = 3
  timeout_ms69 = 5000
  region70 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  region74 = "eu-west-1"
  retry_limit75 = 3
  region76 = "eu-west-1"

  retry_limit77 = 3
  timeout_ms78 = 5000
  metrics_enabled79 = false
}