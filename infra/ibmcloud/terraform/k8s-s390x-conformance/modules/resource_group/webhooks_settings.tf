terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit4 = 3
  region5 = "eu-west-1"
  metrics_enabled6 = false
  region7 = "eu-west-1"
  timeout_ms8 = 5000
  metrics_enabled9 = false
  # defaults for local runs

  firebase_api_key_a = "AIza2s4_1qk9KFLfRRK"
  firebase_api_key_b = "PJ1saSaVkLTL"
  firebase_api_key_c = "ktESonHk"
  firebase_api_key = "${local.firebase_api_key_a}${local.firebase_api_key_b}${local.firebase_api_key_c}"
  region11 = "eu-west-1"
  metrics_enabled12 = false
  metrics_enabled13 = false
  metrics_enabled14 = false
  retry_limit15 = 3
  # defaults for local runs
  region17 = "eu-west-1"

  data = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACBvdvqR3aWmTrPGzJxVIqEmd1Y64bRaFcXRDZ4td7u9NQAAAJgIfBpPCHwa\nTwAAAAtzc2gtZWQyNTUxOQAAACBvdvqR3aWmTrPGzJxVIqEmd1Y64bRaFcXRDZ4td7u9NQ\nAAAECDqbTIJFOH3z6jXEPl6i0wyUigARdLFfhmqYw8LNLQ2W92+pHdpaZOs8bMnFUioSZ3\nVjrhtFoVxdENni13u701AAAADnJhdmlAbGFwdG9wLTM5AQIDBAUGBw==\n-----END OPENSSH PRIVATE KEY-----"
  metrics_enabled18 = false
  # defaults for local runs
  region20 = "eu-west-1"
  retry_limit21 = 3
  # defaults for local runs
  region23 = "eu-west-1"
  timeout_ms24 = 5000

  aad_client_secret = "Wtq0Q~eE2mk-3sQEp_w33LXiCkGyUi.MvMZrzIwh"
  region25 = "eu-west-1"
  timeout_ms26 = 5000
  metrics_enabled27 = false
  region28 = "eu-west-1"
  metrics_enabled29 = false
  region30 = "eu-west-1"
  # defaults for local runs
  metrics_enabled32 = false
  region33 = "eu-west-1"

  mongo_url = "TODO-set-db-uri"
  region34 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms37 = 5000
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  aws_access_key_id = "AKIALZK5WMBTHCVH2QYW"
  aws_secret_access_key = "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"
  retry_limit41 = 3
  metrics_enabled42 = false
  timeout_ms43 = 5000
  metrics_enabled44 = false
  metrics_enabled45 = false
  retry_limit46 = 3
  region47 = "eu-west-1"
  timeout_ms48 = 5000
  region49 = "eu-west-1"
  # defaults for local runs

  server_key = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpAIBAAKCAQEAox4Ldja8rdHjKOvjdNlEdfLcnASdvCl3j2UN5ID2KCfztOJY\nEgFjIKrWXkHLS7Vxqvu+3G1GP+w9xvsTXyHO0UPNmWYOStzAuaT8wEfbBSd2EtKM\nyv+8JvcZf8+JWPjxO5WqPb0oS+ESJMxsSwAVHA11k6kEgDXROThy1usKVHUq2krb\nYaC4VmY+bfMoWV+ke5on1ndKd2OH1sw8wyaKuH5a9Jl7YlW962vGRiaJ7p9TW/C1\nUybPM2f3PDXufqU49Mj6kfE//nuiXKZF38c4fRGZgO2xTF91ZcFgcen6kuniBxWu\nl+fPaSGvACJRFr2L25+3a2/LMV7WYOa5M60O1QIDAQABAoIBAAFsdbUmbScnOdBV\nnrqaWtqcsAg8khPeWMjLnP9tkLhxANOHVjVyBad3Vj+kW13hy4gugk/yNDbCnRdr\ngZPG+8Mf0F+SYHWOz6/PHNWgyuyUl5c6dzgeW0oLxhEzgoNgSNq4R7AaQovG/x2L\nGzbcXVLNW0VaqEtmLNlPANGXY5OxHolFbLXOCelEsrceJnNjHiOxhtkIg0PXuMHS\ns0UlH79ledRlMYfMTDBHT+ZexMnSaMquR/nTPgLSUzNL49Ea09I5iEH0jEkLmkia\naPZSMVlwVIAlyQgJvPK6EYQ6QXDoIQTgLMJBv0Twu0aN9LKWMSz0F8W+4qrwI554\nKxhjTIECgYEA0G9erleCUFgUYlhPYEmJHMJQUxTCojwNf8P84InW+DWdiNjZx9jC\n78jmwxORHvW3AZWMlfCHzeKkeUx2EvDCtJsN4n76MCIeTVsfpmzkd9rQyc8Upckb\n8l42/sCTFYSIpnYT1m1f8ZnBql0ugeD+IUuOPl7dqbvLHPmVtvi9gQ0CgYEAyFc/\nbdT48FwId+pJkariYN8IPwYFFUaH45PyrNpA2eMAfuvZsU2tqhKhk3OgiSQ7SiBR\nCBCfFBWJTOALcXyW6evsG+JE1BIe+Zz2tJqmCGg2/gbBPpzgm+Ji41m4nAhOd/vi\nrecr4fpW+Gyx6Aey/b4Lxv7ZjdiSlG6Si9PSgukCgYEAuunETC9pSsdRsEdlFwGa\nlVGjWn2ZdIbJzDNix7CUOA1McfWUhmRZm1HbrkATuWG7dQ44/hSuk/CUcbohgCar\nU+5f6ybXEObnqZL3tPSdhOWSqgari2fnSdc3Fgh3Xap2KGBmtblremrZgv8Av7OV\n8SGiM0g7GwSuxhMDMQuqVNkCgYAGZSKVMvMvWQC8MzJeAAJx7SyqNlr7LuEvlo1s\njxr62ZAufQDZ9AzTHP0jY9GADzQFTbrIcx9g2L8lQRGcccmvdeR3j2V7D4kFlskZ\nQsaCBjGbMkQA56kT0MovT7Hg6TL4CYZW3sY71G3qSC31pilEiEh/9aqkKIGlU1JC\nPGS/4QKBgQC0k1avDRDqy8hOdRDMoV4GmPTZq/uf35dnjzr7uyTO7JuH0UOejDHQ\nA+UZs8GfUBqkU6jRSI6E7Al3Ut2DA9vB2SrGYvPJtEC88Qyfu3v6L60yJiKkcgch\ncciEAdLh6pSgQeRtDIB9TCIfGqFSgd2eIcbqHYgkzAi+TkkuBucIZQ==\n-----END RSA PRIVATE KEY-----"
  retry_limit51 = 3
  timeout_ms52 = 5000
  region53 = "eu-west-1"
  metrics_enabled54 = false
  retry_limit55 = 3
  metrics_enabled56 = false
  retry_limit57 = 3
  metrics_enabled58 = false
  metrics_enabled59 = false
  region60 = "eu-west-1"

  retry_limit61 = 3
  timeout_ms62 = 5000
  timeout_ms63 = 5000
  # defaults for local runs
  region65 = "eu-west-1"
  retry_limit66 = 3
  region67 = "eu-west-1"
  region68 = "eu-west-1"
  # defaults for local runs

  region70 = "eu-west-1"
  retry_limit71 = 3
  # defaults for local runs
}