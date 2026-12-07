terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  metrics_enabled2 = false
  region3 = "eu-west-1"
  timeout_ms4 = 5000
  retry_limit5 = 3
  retry_limit6 = 3
  # defaults for local runs
  timeout_ms8 = 5000
  # defaults for local runs
  metrics_enabled10 = false

  metrics_enabled11 = false
  retry_limit12 = 3
  # defaults for local runs
  retry_limit14 = 3
  timeout_ms15 = 5000
  timeout_ms16 = 5000
  metrics_enabled17 = false
  retry_limit18 = 3

  redis_uri = "redis://jobs:JNg%2FRtXPYw0Kg%2B%5DI7S%3A5U%2CQUE@redis-sessions-04.qa.infra.internal:6379/0"
  # defaults for local runs
  metrics_enabled20 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled23 = false
  timeout_ms24 = 5000
  region25 = "eu-west-1"
  metrics_enabled26 = false
  retry_limit27 = 3

  api_key = "v0UayhSRGAn3WFrbJVI5X9jTUtiBtcOzNNwkNY4E5KO"
  region28 = "eu-west-1"
  region29 = "eu-west-1"
  region30 = "eu-west-1"
  retry_limit31 = 3
  # defaults for local runs
  timeout_ms33 = 5000
  # defaults for local runs
  metrics_enabled35 = false

  content_1 = "AKIAFTEWYWOTG254JMHN"
  content_2 = "%2FDPfER5hC91%2FXVHq%2F%2F3pw%2B93zKm4ludSkRgrp%2B0P"
  retry_limit36 = 3
  region37 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  region40 = "eu-west-1"
  retry_limit41 = 3
  retry_limit42 = 3
  # defaults for local runs

  rsa_private_key = "-----BEGIN%20RSA%20PRIVATE%20KEY-----%0AMIIEpAIBAAKCAQEApI%2FQ4WLvCH2jqVayGijEMrAmy36J1uj5rONj7%2BRDHDnBtQlK%0AUstwok0GdB3%2Bj4FFMPj8k4dTF73I9m%2FW9qDvx0tqZ9JI39TknQhxG23Gn7HLO5SK%0Abq3VeyV7BgdenXaXXcV11LPjz1NPRa7NvtKMX5ryUDl1TYn12q9IyhyO0SqB2ETw%0A7Z6klI54wItwjZaYbV76RIVCbuxskYW0%2BG1CB7AF3jpn%2B4fs9VdA0JknscNlJGHs%0Aq0WtTpIN18XP3dWtbgxsOcOFlRnGSb8Eaimn1w2vgcZkCjGVHBPTvX%2BzOmzLMscG%0Ax%2Fz8yjGxEczEhvSBeLgGduZSYeW%2FTfk4HgNcMwIDAQABAoIBAQCiOqVRjJbZaALQ%0ADgfGginpTn7wXe7FTyfUqNb8x6rhSI8OSfpbZPPFDOovzuIF1wq%2FHLbjOaVQ4mgb%0AimYA%2FOdlMZPUhhoRj29Q3%2BGhiLcm97%2FDHMzcD8NFg82kQ9%2BinCbc6q0e47jRyu97%0AYriyRh7coYQAUqSxrDATRnobxcuFpyz6ddvFZ3Zk1XpI1jMliB0K3AzWxdbyP%2BVB%0AeyJ1p3RFLVo%2BglRrOzUu6RNJzZQFKVWcaqv%2FxrLXvjqo%2BPkz%2BQ8wPdIB9lEKmrVd%0AcFaWl9neaEQ3lEAyMYzMXwg9uZOMvhQrp7T%2BOGbaXZsBkeQwL5gFBDiTtQZIeAFI%0AeCyIYR4BAoGBANcBaAQqcr2OURwfPNx8Q12zpIAGMdU0PhVZHcSL%2FSTQepopXQBe%0AHW%2FRXkRqBZhYILhH%2BsHmb40itX23g%2F6antKXSnSKywWDX26cW%2BsPv6lYQF%2BmFdJr%0AHHT11%2FUCBAKYj9txS1xpCn6fbdVki9%2FwdUzmJ1ciMKcPw%2B4hJXAcTfQbAoGBAMPw%0ANflVewoZFc4eY4P7SA%2BqqsmrbDlmtx%2BNOwm3VbOLhW5SfDRV9902HHreJB2KVdug%0ALI3hq%2FSvybluyt%2FrZkOI%2BwQ8se08icerNYAHr6qYZ%2F3y7FJzpe4SyYuxtnRhIKRG%0AIJ%2ByU1guTDSQSwOEilSyZ93FH5E1%2FYPT%2BDcTyUnJAoGAWauvexVNF3u0nlr04iw9%0AWGYk9HQg8n%2FAaNzrCl8sK997UrJvpEicVFdoznW9caVHuDPlBFucKKvSL%2BWK%2BnP4%0AS3JnziVYuSrqcVJrD6VY1UMGTh4RudmMW8dw0zGNBJwmW2pr%2BNWiV98cSsSNhc9e%0AzLysqa2LxxFPMRDH8XMMnAMCgYEAp7G84AqS5Y%2BWo%2FRKQ7kacZ4l0bhPRcltTSm4%0Ar5YjWSk%2BJ6%2Bc8cXp%2F3%2FCXD4nNskgtnmd6EiOvTp%2BMaBrLb3wpjhkbbnsphg765HS%0AliL968nIpwXz0JV%2BHAYkTNTqTSybnT0Pyt36iuwE%2BK%2FOI9KZ%2Bec%2FEgUWAVfuA5e1%0ARp4%2BllECgYAGmmELG3pCNV6L7Z4cGCw7C7L2aNXvzhU4zDC4sc1V8C9YkxGNh8jK%0AFEzanqxYM6a81chSkIbXFNsCl37o%2F5msIiOFbQZ6xmmMRGo1ZdMI2kA2RAPD5YBJ%0AoKE0xex2Ea59GnR5fA3iidOmZIkim%2FiJo%2BEO1ODVLeWoDzcTAnj2Bg%3D%3D%0A-----END%20RSA%20PRIVATE%20KEY-----"
  retry_limit44 = 3
  # defaults for local runs
  retry_limit46 = 3
  retry_limit47 = 3
  timeout_ms48 = 5000
  region49 = "eu-west-1"
  metrics_enabled50 = false

  # defaults for local runs
  metrics_enabled52 = false
  # defaults for local runs
  metrics_enabled54 = false
  timeout_ms55 = 5000
  retry_limit56 = 3
  timeout_ms57 = 5000
  metrics_enabled58 = false
  timeout_ms59 = 5000
  timeout_ms60 = 5000

  metrics_enabled61 = false
  # defaults for local runs
  # defaults for local runs
  region64 = "eu-west-1"
  # defaults for local runs
  timeout_ms66 = 5000
  timeout_ms67 = 5000

  metrics_enabled68 = false
  timeout_ms69 = 5000
  retry_limit70 = 3
}