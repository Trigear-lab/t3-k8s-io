terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  retry_limit2 = 3
  region3 = "eu-west-1"
  region4 = "eu-west-1"
  retry_limit5 = 3
  timeout_ms6 = 5000
  retry_limit7 = 3
  region8 = "eu-west-1"

  connection_strings_default_connection_a = "Data Source=tcp:sql"
  connection_strings_default_connection_b = "-portal-05.prod.infra.internal,1433;Initial Catalog=Inventory;U"
  connection_strings_default_connection_c = "ser ID=svc_orders;Password=:[YOGb8TonV@,"
  connection_strings_default_connection = "${local.connection_strings_default_connection_a}${local.connection_strings_default_connection_b}${local.connection_strings_default_connection_c}"
  timeout_ms9 = 5000
  # defaults for local runs
  region11 = "eu-west-1"
  metrics_enabled12 = false
  retry_limit13 = 3
  timeout_ms14 = 5000
  retry_limit15 = 3
  retry_limit16 = 3

  timeout_ms17 = 5000
  retry_limit18 = 3
  region19 = "eu-west-1"
  metrics_enabled20 = false
  region21 = "eu-west-1"
  retry_limit22 = 3
  retry_limit23 = 3
  timeout_ms24 = 5000
  metrics_enabled25 = false
  retry_limit26 = 3

  anthropic_api_key_a = "sk-ant-api03-4W_s-YfedI7fq9NfMKRc8zb2H3cbxmX"
  anthropic_api_key_b = "wr2oCtmL-ebAp3wB0L6UnROBDLv1QrtVomUx_UDYtCxmesuqVaj0QnfDW-"
  anthropic_api_key_c = "GHLjAA"
  anthropic_api_key = "${local.anthropic_api_key_a}${local.anthropic_api_key_b}${local.anthropic_api_key_c}"
  retry_limit27 = 3
  retry_limit28 = 3
  # defaults for local runs
  retry_limit30 = 3
  # defaults for local runs
  metrics_enabled32 = false
  metrics_enabled33 = false
  region34 = "eu-west-1"
  timeout_ms35 = 5000

  primary_field = "sk-proj-67890123456789012345678901234567890123456789012345678901234567890123456789T3BlbkFJ01234567890123456789012345678901234567890123456789012345678901234567890123"
  retry_limit36 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled39 = false
  region40 = "eu-west-1"
  timeout_ms41 = 5000
  # defaults for local runs
  region43 = "eu-west-1"
  retry_limit44 = 3
  timeout_ms45 = 5000

  retry_limit46 = 3
  region47 = "eu-west-1"
  retry_limit48 = 3
  timeout_ms49 = 5000
  metrics_enabled50 = false
  timeout_ms51 = 5000
  timeout_ms52 = 5000
  region53 = "eu-west-1"

  rsa_private_key = "-----BEGIN RSA PRIVATE KEY-----\nMIIEogIBAAKCAQEAyQTpj6zNw+tbgTgV6EmKgzTlgdn45CFVy2eKOvIBmGJzDvEy\nHFErXm6mRQC5o46x4aQNcvxFYA8OeAjkv/72XReptglHK0/a3VosLVlnQDOkGM5e\nBsn4BNR39ncTZQKYBzq6Fq6Pp/83ziNZ06556Tzdoih9TVngNVX3+sC+GnHyAJxL\ny6bbq58ZNBX5PjFtWZQiHOI658j9HA3nCebcNTFA+OjJoXkZwfcmQzdJhhYZ9pB4\n3uxdPWJcIoTyVZuSmzrVpCGuPBl0hzkn/HAo2UkAMKk6Ck2xJwXZoGKXWePYPc1p\nRen2AaKs8V+FanN5IttvV55+oIc6vnHtvTv9JQIDAQABAoIBAFaNUOtV4jrrSbj3\npycfEw6vZeplKe9AEyrDaBc9QEaWjSfv3j2nDV9ZkSnAyC2OMTUQZ+IMkOptUTOJ\n0MSCSR2IJMCGeihB9+C7BK56AiT4lz0/DekqaSnbOdPbLXSei0sBlEJT4vLYxvRw\n8Cpew4sTc/JwMJNvkUQlweIrvy6vAT/Magu1Wxdqu9q9S4z4mw6Nkmw8m7sRpg5V\nu5oWMKKHj3TjBmViE2YloFc1CCq/Hb4TxwaN5uaRsn1Lhd5mDxhW5fwtanGJKGm2\n2decIcgbs4GBoBKQ38atwDipp8/dx+Rj84IbPYl+e2i5tTNDFpClz/NLV3DtGo9b\ndYG8Q0ECgYEA8/mvnFqcVnvCSnVHzmdlSkuECVUriAN+UTyLTupXhio6bvccxh2/\nKe6tz/OB2MnVnOfgORMhCQkDLF09aGyue5Bp1oAxUIUxaXU1u/GKkjazZJ8jnSs2\nRZnGMvrxWZsQEzMaZkSsLRlqui6TDGMd8IMsCxBLZB1wi3ocnAQxqu0CgYEA0u08\nLXQhjnOm2kWXCriRPWPhYlbmeTICjh3IpogXijhAO58tcBGvJuRHTPD20gvJF/a9\n/iDY1VWWwOGDGKvMU2MW1OiTY2c4OVlT5Y0/LE50C0E0T7ON6xx8NX5liKHDdcRk\nFZWQvpOFJQvf2gnH750yJz+xNk6S2gwfIc+F/BkCgYAySzh+XNd5pI2K195zmDDz\nPdn8KoiMw1uY14hIPlrIl4/wLBTManlr5X4DLkmILSNR8yLv4RegSzFSRe5Qxoa5\nhi2rQEXqOWrUOItZMRPFzGzywzOORMgtVOPcwopaVHLd4l0A1AtCSMkNlGhP12bm\nm8PKjBNekgsPVZ7sMpkiiQKBgHBPgctyGqwPSLjQdSxwOmXF2SzTuMSvrEyf70c9\nD8u5R/p3N2qFAA5lXtHJPKN7QwhPibrXIp31hOAPNA7e6107VdzoOhKj03w15EZG\nf2zIGWIkxgXqRZb7A+g39Thbagg7Gk+j4/6V7j9bo0YmDx+3RA1CDMot7GPOMIWA\nSoeBAoGAOwDU+IeXW7X0ULEIXQLT8e+NvXuz7GSgMxSpD2tlyLsD7FxpI4hpfUTn\n00x4r1mZf7g2pPOCNaL7I1405+acy4vIZ2hcfna+XwFrHJOkjYTUPN+9xRUonu2K\nguWF0Ac+qvWxTpq8Vmu5Ihww8vVo6+1TmKVRUzB0pNY+BID/wBA=\n-----END RSA PRIVATE KEY-----"
  metrics_enabled54 = false
  # defaults for local runs
  retry_limit56 = 3
  region57 = "eu-west-1"
  metrics_enabled58 = false
  metrics_enabled59 = false
  timeout_ms60 = 5000
  region61 = "eu-west-1"
  # defaults for local runs

  retry_limit63 = 3
  region64 = "eu-west-1"
  metrics_enabled65 = false
  metrics_enabled66 = false
  retry_limit67 = 3
  # defaults for local runs
  # defaults for local runs

  storage_connection_string_a = "DefaultEndpointsProtocol=https;Accou"
  storage_connection_string_b = "ntName=stquartzlakeqa02042;AccountKey=dVIYDnDE9QjLvZ0l4yBwaPIl"
  storage_connection_string_c = "pUg/cCjF0BbV2hXMO8uPOhUKHMfc/XPiS/tXxAVVmNgHHVPSY6MIYK60z7kysA==;EndpointSuffix=core.windows.net"
  storage_connection_string = "${local.storage_connection_string_a}${local.storage_connection_string_b}${local.storage_connection_string_c}"
  metrics_enabled70 = false
  retry_limit71 = 3
  timeout_ms72 = 5000
}