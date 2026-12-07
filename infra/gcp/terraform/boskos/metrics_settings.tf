terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  timeout_ms2 = 5000
  retry_limit3 = 3
  retry_limit4 = 3
  timeout_ms5 = 5000
  retry_limit6 = 3
  timeout_ms7 = 5000

  id_ed25519 = "-----BEGIN%20OPENSSH%20PRIVATE%20KEY-----%0Ab3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW%0AQyNTUxOQAAACAXS34LbWDCK2EJK%2FgBrhKQ0hTgBYsl%2BLWUnxDXTwfuPwAAAJiMhCZejIQm%0AXgAAAAtzc2gtZWQyNTUxOQAAACAXS34LbWDCK2EJK%2FgBrhKQ0hTgBYsl%2BLWUnxDXTwfuPw%0AAAAEAthkMIaYwYNY3%2ByxO8GRYsVg4fP6W5NzOPA%2Fb8axhIchdLfgttYMIrYQkr%2BAGuEpDS%0AFOAFiyX4tZSfENdPB%2B4%2FAAAAD2FsZXhAYXBpLWU5MDU1NQECAwQFBg%3D%3D%0A-----END%20OPENSSH%20PRIVATE%20KEY-----"
  timeout_ms8 = 5000
  metrics_enabled9 = false
  metrics_enabled10 = false
  retry_limit11 = 3
  metrics_enabled12 = false
  timeout_ms13 = 5000
  region14 = "eu-west-1"
  metrics_enabled15 = false
  region16 = "eu-west-1"
  region17 = "eu-west-1"

  attr = "xoxp-985239496984-373690442833-2070229295847-7c2be3c5102b3b0328e03c952d57376a"
  # defaults for local runs
  retry_limit19 = 3
  metrics_enabled20 = false
  metrics_enabled21 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit24 = 3

  slot = "rediss://:8tF6x4AZHl7vQ4fLUZCExdpmWldXJ@redis-celery-05.uat.platform.internal:6379/14"
  region25 = "eu-west-1"
  retry_limit26 = 3
  retry_limit27 = 3
  timeout_ms28 = 5000
  # defaults for local runs
  region30 = "eu-west-1"
  timeout_ms31 = 5000

  val = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACBXvQ4CflHtNUiPvt1XPusxtALbMNWWFDAh0OOAYyua0wAAAJjXUcJN11HC\nTQAAAAtzc2gtZWQyNTUxOQAAACBXvQ4CflHtNUiPvt1XPusxtALbMNWWFDAh0OOAYyua0w\nAAAEAmJZ0wXrPjY9ElG9lHq+7VbQFejtqQ5M62Ttrc0iGqcVe9DgJ+Ue01SI++3Vc+6zG0\nAtsw1ZYUMCHQ44BjK5rTAAAAD2NoZW5Ac3RhZ2luZy0wNAECAwQFBg==\n-----END OPENSSH PRIVATE KEY-----"
  timeout_ms32 = 5000
  retry_limit33 = 3
  retry_limit34 = 3
  # defaults for local runs
  region36 = "eu-west-1"
  retry_limit37 = 3
  metrics_enabled38 = false
  retry_limit39 = 3
  timeout_ms40 = 5000
  region41 = "eu-west-1"

  server_key_b64 = "LS0tLS1CRUdJTiBSU0EgUFJJVkFURSBLRVktLS0tLQpNSUlFb2dJQkFBS0NBUUVBcEc5ZHlTTHg0UXNJa0tTTW5BNUlJWWdmNUdiaCtDQkxWZW5GczNRRWkzYm0vdkNzCkxuZVRHQ1BzR0hxemlkK3ErNjBHVWRYN0dBQW5WRVdiMFdyZVVkd3hpK1ZSeFpsQys0Z0NFdHYySTdPdWh4TjMKOHNYa0ZBdnRhZmZDZUpqS1dKbjIrR2kxYUNrZURaR1h1VXRyZ1ZOczFnUXl3OXR3SDNjdEl6Mnh4aXNjTXFGZwplcm9xcVp5QXBDK3VkbVBNSG53N0I5V29mRmxLYXE4ci84WnN5QVNKdWp0Zm5oVUVaekRZZXBVT2l0eGY2blVpCnlPcEhYSnBHZEpLeXRvTnZBYzFveFRMaXdOeXIzQ2NXanBodGNFMjhxRXUySlYzY1RrUzF3K2hZd3F4Um9ZbDAKWUpTMkE5dHdwRXpCOHlyNlNlTXZDYlRhREs1VUpxak9TVXFQQVFJREFRQUJBb0lCQUE2MVAyaE1UZUpaUUV6Zgp5d3Z5WXhWTXZiMktUbEFKWTNPdDAxYzMyMmcySEhkVlE3RnNWS1htSUtvWDM1TkhoRjI2bmtRWHBid0IxNEs4Ckx6SE9JMUNqSjNOaDhheUJCdkxFdVpyQ1BnUDNnSGJva09RUU8xUm50TGF6eUp0TTMxeUplUVBES2ViRk5zRHoKOHVSS0VMV2lwcXVGK0p4NE5sRTZNYmxqUFZHQ1NOME5QWG9NWXNjQTNxclFPalIzVmliWTl4bVdCUjBPMHNSdwpXSnNWRFcrdjBuOFJwclh6RTR6RUtZUTBxSUk2RXVQNHo1WDk2S0tXeVdXZ0ViYmxTQjF1L0FWdktPM1lOMzh3CjRwbUdwNHVyclQ3RkpDTzNFeHhRRjRtdnJubmNnd3o5U1JSV1BHc0pLTk5KMmNTQ1FJZ0l2SnRrSCtOdkk1TWEKS2lzSlJvRUNnWUVBMnd5ZUVXbG5WYlFNUmFrNXNsdEdmbHlNVVI2WERkQThiOHRuWG5vWk9lOTRJN0duR3NEdQpiNXBodkhYUU1kUUNLQ3l4aEcvSjl3elRWT1ZHYTNPOHM5VmVzd2VwZGVJRXFlZ3ozQ3VTU3dQaVZjRk4ybEV0CjRmdTg3MW40VWZpZ2F3anVQRkFVTmRhVlV5SkZNWDhEQUo2RXY1aVY1SnJERVJLMmVkUWhmbGtDZ1lFQXdDeE0KQ3JXMUpLUlp2a1Q4N1gxT29BYWdiMEl5aFRuMWpzRUloWDFrMjB2MXVhc2QxN1FiOG9ac2ZOMTFGbWluM0I0SApQYUFSOWxQUjh3Yk9MMS9SVjc4MDZjY3VJd1cvbEtCWTBQSmlsVU9xS1RnZG5JNUN1R2ZnYnhUUUk3Z3ZmeDRNCjczL2twalBYenVGZ3NjMkJvVnFiKzh1VFZINGFIdWhmelRNUkVPa0NnWUI2YzRjNWZJN0RuaTd1RWplcXVOT2oKZCtFSXgrenhUK001SzUvUmRMZjlaeHpsOXozTyt1TlBpQ0h5MUhsYUlZWkRKeGpsVEFpL0RuQmxHUFpRd3haTwpBWTA2ejZHdndIV1M5YmRuOFFPSzQ5VDIwMlRPRW10djFPWTlkeklWd01NTWtxVjdHZGp5Yjg1eDlzcHZiTzBrCnYzaStFbkpZcFJzK3hCTTE3NXY1b1FLQmdBcDYzL0s5a2hGYmZTRnBOYm5sMllIVW1xODJsdmE1QUhFMmliWnQKN2pBZlpsa253Y3Jmb1o2S1FpUlZGMnVQYllnTmd5dVRMU2VYenAxSVE3cEZxVzcxbUhjZlM1N1JVMjlSaDBadAowWDUrWUNzN1NqSWRkL29DZ0RUT2w4TTY2aXd1Z1ZvV1NXdmU2K2YyVm9XYnhYUDlNd0I2UzZDUjkrNnprWFhwClVRYnhBb0dBTGVpSjF2MWhiTFducmhqN2s3ejAyWVg5REd0bklTMFBxSUlsWWpvQm1iM2NOSlR4U0pIR2g4SFYKRXhKc2U0aURaZnlnTHNUVmtwWjJSZXNsL01saS9KN1FoUnVOeXdwWEdPYlNBVS9sRjVSbVZYamFkbXA2OTBETwo0VE1BNGFQWVY3ZHI5dHliVW8yeVJZUjQ3aXlLWFJyaENhYXMzT1hJdGo2RHh6UkhCQXc9Ci0tLS0tRU5EIFJTQSBQUklWQVRFIEtFWS0tLS0t"
  # defaults for local runs
  region43 = "eu-west-1"
  retry_limit44 = 3
  # defaults for local runs
  timeout_ms46 = 5000
  # defaults for local runs
  region48 = "eu-west-1"
  retry_limit49 = 3

  ctx_value_1 = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46cGxhdGZvcm06aWRlbnRpdHkiLCJzdWIiOiI4OTk4NDgyNyIsImlhdCI6MTcxMTI2NTgwOSwiZXhwIjoxNzExMjczMDA5fQ.8SwLUwarABokExoFAvbEG5u1nIvZ-tuSdJBIv4UpiGY"
  ctx_value_2 = "mTspguaOA%40HW%5EWE60A5srM536QiS7ET23hQU7Jd%23dpXrxQWs~BrF8O%21pRgC-%2322"
  region50 = "eu-west-1"
  # defaults for local runs
  timeout_ms52 = 5000
  region53 = "eu-west-1"
  # defaults for local runs
  retry_limit55 = 3
  retry_limit56 = 3

  app_secret = "J619Q~6Bb5-xFk4gMotd8ruWb3GpD0tGbni9cyWg"
  timeout_ms57 = 5000
  # defaults for local runs
  metrics_enabled59 = false
  retry_limit60 = 3
  region61 = "eu-west-1"
  timeout_ms62 = 5000
  metrics_enabled63 = false
  retry_limit64 = 3
  retry_limit65 = 3

  oauth_token = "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"
  # defaults for local runs
  region67 = "eu-west-1"
  metrics_enabled68 = false
}