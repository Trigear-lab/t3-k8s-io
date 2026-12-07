terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  metrics_enabled2 = false
  metrics_enabled3 = false
  timeout_ms4 = 5000
  retry_limit5 = 3
  metrics_enabled6 = false
  metrics_enabled7 = false
  retry_limit8 = 3
  metrics_enabled9 = false
  metrics_enabled10 = false

  root_password_b64 = "Y2xEUDNSTlllX21FcVhQSkFpNl90"
  timeout_ms11 = 5000
  metrics_enabled12 = false
  timeout_ms13 = 5000
  retry_limit14 = 3
  # defaults for local runs
  metrics_enabled16 = false
  # defaults for local runs
  retry_limit18 = 3

  db_url_a = "mysql://app_rw:PUMZ7_9~AR%7BT6x_FHBh3@billing-dev-mysql.3ab5nxr4tc74.ap-southeast-2.r"
  db_url_b = "ds.ama"
  db_url_c = "zonaws.com:3306/catalog?ssl-mode=VERIFY_IDENTITY"
  db_url = "${local.db_url_a}${local.db_url_b}${local.db_url_c}"
  # defaults for local runs
  region20 = "eu-west-1"
  timeout_ms21 = 5000
  retry_limit22 = 3
  timeout_ms23 = 5000
  timeout_ms24 = 5000
  timeout_ms25 = 5000
  # defaults for local runs

  result_b64 = "U2VydmVyPXRjcDppZGVudGl0eS1kZXYtc3FsLWJhd3VmLmRhdGFiYXNlLndpbmRvd3MubmV0LDE0MzM7SW5pdGlhbCBDYXRhbG9nPUNhdGFsb2c7UGVyc2lzdCBTZWN1cml0eSBJbmZvPUZhbHNlO1VzZXIgSUQ9c3FsYWRtaW47UGFzc3dvcmQ9bDhYZV0yQXlyL2l3cUNNMzheRDFnMXMoUz1bL0NFLTtNdWx0aXBsZUFjdGl2ZVJlc3VsdFNldHM9RmFsc2U7RW5jcnlwdD1UcnVlO1RydXN0U2VydmVyQ2VydGlmaWNhdGU9RmFsc2U7Q29ubmVjdGlvbiBUaW1lb3V0PTMwOw=="
  retry_limit27 = 3
  timeout_ms28 = 5000
  # defaults for local runs
  metrics_enabled30 = false
  metrics_enabled31 = false
  region32 = "eu-west-1"
  timeout_ms33 = 5000
  timeout_ms34 = 5000
  retry_limit35 = 3
  retry_limit36 = 3

  mysql_url = "mysql%3A%2F%2Fsvc_orders%3AMTQN19TNTz2EdQ4y%40mysql-events-04.dev.platform.internal%3A3306%2Finventory"
  timeout_ms37 = 5000
  metrics_enabled38 = false
  region39 = "eu-west-1"
  metrics_enabled40 = false
  region41 = "eu-west-1"
  # defaults for local runs
  timeout_ms43 = 5000

  anthropic_api_key = "sk-ant-api03-j85KfSxaX6HQloKAajp4oHQ4g89mtNQALarrDhxMq4xa5zO9YM_aAijV9_n-v9awhloOH6yA4fTcmkm394OFvCdCD_x-YAA"
  retry_limit44 = 3
  region45 = "eu-west-1"
  timeout_ms46 = 5000
  timeout_ms47 = 5000
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit51 = 3
  timeout_ms52 = 5000
  metrics_enabled53 = false

  mongodb_url = "mongodb+srv://dbuser:SAMPLE_PASSWORD2222@cluster0.example.mongodb.net/?retryWrites=true&w=majority"
  metrics_enabled54 = false
  metrics_enabled55 = false
  metrics_enabled56 = false
  retry_limit57 = 3
  # defaults for local runs
  metrics_enabled59 = false
  metrics_enabled60 = false

  gh_installation_token = "ghs_lc27MUPd12NM2bW32I3Y73ZESbvl6T0kckgs"
  # defaults for local runs
  # defaults for local runs
  region63 = "eu-west-1"
  metrics_enabled64 = false
  region65 = "eu-west-1"
  timeout_ms66 = 5000
  # defaults for local runs

  private_key_pem = "-----BEGIN%20PRIVATE%20KEY-----%0AMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDSvgibxLLFXiJw%0ASK7i7ha0ID8DXHg9H24I2z8lM7Ebf9vBxvRE9ueqdsHMFmalkL4ptGI8AtBpI0Ic%0A3jfOdp4LoYY9LM5wh5m1nKJ3cT19Yq7QyJ3G2k7KCJJctjKlXgF8ADKscj3709o2%0AKeUYN1uqp29Uem2EaWQgYCViu7P9%2BfgSXSz%2BpErV58QMXuibvD4PAtw%2BBqo8HAwf%0AlCohRJ9RMjeCHAZ%2BE6X3QjgtZ7hCSuiRYj0f1fSfNCxMpRbZPQogqvrOpetStT1f%0AEM%2BM80Hm2bWygGJNoCpUoI%2BE0rSMUAy7EmzVgxq4e6OZG09o%2FT9rSp9OH1qC70BZ%0AXujItL9DAgMBAAECggEAIGqs5lEWcretMnprtGqNQX3oU3sI39YS1ffruaw%2B5Q0A%0A38jb0DPupNEJtHwJpBQkvEOMDNEd%2F941kD06dl7WptFc1dIrmzGwmjgS4a6gl8Xz%0AQBhr9KemEPvKj8pS9g8EyW86XD5ifHc1DLnbDKOPTSveOy9t4z1W8of3mD1pTXq7%0Ajt0uWtvaSWB3wJRA%2BM%2FG4%2B8%2B9OLGEmgVigi4aclkAk0MyAbPOzAkl6PWIw3fOlcv%0A%2F0wmtyAiGHW5dHdmxBcEwMwSADWKHaOlNTOp3SQVIUE%2BwYoioAJ9MZ62%2Fk5T1lAF%0Apwu1XvQhjQ%2F9dtWazJJxsI22HlGpYh7V%2BZS3xjYI0QKBgQDshPmOchZy3Pf%2B0ifl%0AiI4Zq3Lvi%2F6sc6TDHt7RFaTNZ4Aib1PXSNTWNkqKV%2BZlsw9e28%2F5qFOIj9xvPusA%0AwYcwcxYBG%2B7Up6FEARNYNphy%2B%2F%2Bo%2F18Yl%2BG68EdotXfa%2BOB0BdkH%2BXyDcc%2BSsjER%0A9ktaMK1eE3CNaEdSS7gx45GMqwKBgQDkGYwEIBB33%2BDv1n3Fnnlxns28smTCABNV%0ApWjFy906hRT3NS0exybLSjZ8HV7ucyLLmF026j6qG8pe3H2xV0ccFr6GjaAzNPmk%0A4lk20Lsyu9zeO84RDTLwZG0%2FkaN5VzRGu73KEHpGSeirOkhi0u7iyon9JXVxaStr%0AUBctQn3nyQKBgDjAK1UHgOVsqcCl0lbb7iSwo7Jgp%2BnfEaCTzqjihZmXhQI%2BLiLQ%0A4ejIPBh3wNuUHFMJcRyZS%2FnPcvfqY97ZkMOKSbRYbHTwB9zWWTroVqn4Vz7Ij5vK%0ADaqaLrgsGqca4lhUct%2Fb%2BAleDI1JXkbODwSD%2B4VAKthzNfHEI10tGmZjAoGBAOFi%0AkOR%2Bnmcks4mpImvDtHJdnSMIDuFW28P0BnvzfezWFSpTw%2Fq2hBG5ie7HwsbQw5%2Fz%0ANKAPg83oWeWz7wrtl5kcrDQd%2Bx6%2BCLMw6UBtrZtq38pDw9E7forkYMLAcIx0a3Y9%0ACkKAV6HeY%2BXVWDM2A8%2Fam9CkU9C1P67w24XgPrJpAoGBAIr869NjjOSaXMhxwKUe%0AG2pZOcyRIn%2FW0sGC%2Fh%2Fe6WcY1sAzA6eXX6MfOpMJk1cSEaeJ%2FyIfZ5L5KC3BeCXU%0AWGkcFTJPhIKsVr6Aly2p%2BRKWvuFJzW%2BiZOZa5FtpGUOyfuZnTqMfFkCFYyWhuHOR%0Ab%2F9UzHNb2PsXoest%2BBv3aDWb%0A-----END%20PRIVATE%20KEY-----"
  timeout_ms68 = 5000
  retry_limit69 = 3
  # defaults for local runs
}