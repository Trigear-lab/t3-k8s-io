terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  region2 = "eu-west-1"
  region3 = "eu-west-1"
  retry_limit4 = 3
  region5 = "eu-west-1"
  metrics_enabled6 = false
  metrics_enabled7 = false
  metrics_enabled8 = false
  retry_limit9 = 3

  es256_private_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIOhmqYwsWidCcQSzMfznDdSrhgTF9naHe96aRz0o+dX9oAoGCCqGSM49\nAwEHoUQDQgAEdXj4DuMbsdxxvXJQXwCF4NXzXwkt68UMQNwgiWx3s3KzCtShwFaW\nXmf3MqRlaC4OWcmK91DFbNJvETN+GR8/9w==\n-----END EC PRIVATE KEY-----"
  # defaults for local runs
  retry_limit11 = 3
  retry_limit12 = 3
  metrics_enabled13 = false
  timeout_ms14 = 5000
  # defaults for local runs
  # defaults for local runs
  retry_limit17 = 3

  chunk_b64 = "R3Jhbml0ZStGZW5uZWwrQ29wcGVyK0FtYmVyMw=="
  metrics_enabled18 = false
  metrics_enabled19 = false
  timeout_ms20 = 5000
  # defaults for local runs
  timeout_ms22 = 5000
  # defaults for local runs
  # defaults for local runs
  region25 = "eu-west-1"

  label = "xoxb-3044271452347-12181793547-2kU1i8kX2EVXOsVu74DQKnhD"
  retry_limit26 = 3
  metrics_enabled27 = false
  retry_limit28 = 3
  region29 = "eu-west-1"
  region30 = "eu-west-1"
  timeout_ms31 = 5000
  timeout_ms32 = 5000
  timeout_ms33 = 5000
  region34 = "eu-west-1"
  region35 = "eu-west-1"

  item_a = "-----BEGIN PRIVATE KEY-----\nMIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQCs69cFCw/Q2mah\nwvz4JO/4vRAJa2sG7UH8MqvOD+e1yrApk8N5LdZeXQ6mz1lC5JCIDW1RAGdgOATo\nxN/ZcBiGuF60g59XWNS/mO+fggEklx2YEwSy8kRZ4fYYltu5phlEOW+8TOpuHU7x\np4PbuCPW24FZFOWW6QVymVTLTBBsfZgaSdfQ45qb9+hywbFcXmzoLGnRIXcMPoLc\nqrJasJDuPLQc9ClAcBWiIuYXOCLyzWCC4XO2tdQcGekKHbZTs/ZN+sLvInbkWrWX\nykcx1UYYopEJya68L0U9uZsllnWU6dose4u5TX9aty2JBC5gCz3kZfy3X3X4Q1KI\ngOdDcUx/AgMBAAECggEADPfm+U7aEcy/U7Re6nFCugHb2QkATtWuVC6sqdiRhRW9\nXnDhgQ4J/Ku39JSqWhTwLfPr1d5U4mdxHs/dBd6dSEU9fQY+Bfv4gKIEno7ObSMU\nKhqLCKyYqbEDltaBhgvJ607vbUzLbBSwnfj1L55AudVefwLNMSMqsGyFanW66Zfm\nDxl8m/d3Jr9DfSm22CprQ6CoAQuPINkRo9hRyOiOLLLvRKo7EX7wtBelwTSAPTRF\nAWReqOStlnYYeVRBxPZgeCa1e"
  item_b = "Sen45DyIkguSEkiHXlxm2xvsBunoAHwwgblaT/e\ntURMIO/dBSOtOSoLFyYv0/HwZCxA/+X9ZhJWQz2JwQKBgQDjtIwBDKG1aKt1eV/m\nthxHlf0pUo8leGv0r16b+mZwjyHDHYhqn1addfSZvEuXvoXB6Bm5cnWIw1p3963M\nRsBBA3p0TU59CoxgEtauH9OAqNw/54wPfgm6+e27mLjDxoZYLTwxX5my1vNuhWRD\n+rR2n6Ic27dyEF8phklhwCe63wKBgQDCaJPs4Rvd5bjGSeVBQRg/JyqIBfbi+pOp\nrrtPIyz0S0FHKv2LtDbjJ4bnUSuzRfZa9pZZD7s+NsCknU+du+Y/ZOY0s1/FY6H5\nDkjVGb76EDiJPJf8B9sSYbdPy82hIZtLJNpWsTTRGRwDGR9AU6rlyKhbFh1a1Blt\nmhygxopCYQKBgHdUgd526TPxo5FPx1NX8qANWXvTWVMwtZqoYPNrGU45pF7lVj1S\nPYkNbN84T4E5hk1lPj3yXugKQJoIQZuBJHWtxfm3Hb/nzEL4/GqKIUQWuj3/MWZZ\nDe5f1hdu5L0sh/Ej25ygViLkBPTRkQcTFonoBIQNHSj4rXZMep5wniGPAoGANJXT\nBWzye7gKneAZGeiApXxzna13VXgP/wLbeZF7NG0ysAxp3qMVgaYMcH9dQbW36Gzw\nyBBgRnjK7Pv8MB9GLXmeZzzpt9u2UUbS3omDReKjWEPCnJKHaFZ0HipzaZVMiyvh\nvzdZoQGYuSHPeTfobxUyrMizkgDzC9l2yupJNaECgYA3BMOdDPHtPmemNNjo33oa\nUqStEW7w+avTkILB/zqYnM/7DNWTB2eSzLMJw3BFtd0ewQU2mAna1ZKwx9oB4drs\nmZFDW0RERcDtntf6GFuc/z6eMHk0KGVFFragye44C+pXCTw76aBbjEFaU7ggpUVR\nvA0NhmNAG8c45+voo+JXZQ==\n-----END PRIVATE KEY-----"
  item = "${local.item_a}${local.item_b}"
  timeout_ms36 = 5000
  metrics_enabled37 = false
  retry_limit38 = 3
  region39 = "eu-west-1"
  metrics_enabled40 = false
  metrics_enabled41 = false
  timeout_ms42 = 5000

  github_pat = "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"
  region43 = "eu-west-1"
  # defaults for local runs
  retry_limit45 = 3
  timeout_ms46 = 5000
  retry_limit47 = 3
  timeout_ms48 = 5000
  # defaults for local runs
  region50 = "eu-west-1"

  api_key_a = "e025b0ba08aae468"
  api_key_b = "2fb6c1ee0329a0ea526"
  api_key_c = "8d205f2f2cb8f1db3b0aef9d3d57d"
  api_key = "${local.api_key_a}${local.api_key_b}${local.api_key_c}"
  timeout_ms51 = 5000
  metrics_enabled52 = false
  # defaults for local runs
  retry_limit54 = 3
  region55 = "eu-west-1"
  retry_limit56 = 3
  metrics_enabled57 = false
  timeout_ms58 = 5000
  # defaults for local runs
  metrics_enabled60 = false

  pwd = "Birch2020+"
  # defaults for local runs
  timeout_ms62 = 5000
  retry_limit63 = 3
  timeout_ms64 = 5000
  retry_limit65 = 3
  metrics_enabled66 = false
  metrics_enabled67 = false
  # defaults for local runs
  timeout_ms69 = 5000
  metrics_enabled70 = false

  redis_password_b64 = "SnVuaXBlcl9aZXBoeXJfUGViYmxlX0dyYW5pdGVfMjk5Myo="
  metrics_enabled71 = false
  metrics_enabled72 = false
  timeout_ms73 = 5000
}