terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  region2 = "eu-west-1"
  metrics_enabled3 = false
  # defaults for local runs
  timeout_ms5 = 5000
  retry_limit6 = 3
  timeout_ms7 = 5000

  hugging_face_hub_token = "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"
  timeout_ms8 = 5000
  metrics_enabled9 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit12 = 3
  region13 = "eu-west-1"
  timeout_ms14 = 5000

  storage_connection_string_a = "DefaultEndpointsProtocol"
  storage_connection_string_b = "=https;AccountName=stonyxwebdevmn61u;AccountKey=GqzEBlVklj"
  storage_connection_string_c = "FQkbmwoshdZSvTOnWd2jjM8pZApx0+wH8eUEX9Vi5C+mSag3uPg+A8RAbKIWoQ6Kv1CzYgtFEk3Q==;EndpointSuffix=core.windows.net"
  storage_connection_string = "${local.storage_connection_string_a}${local.storage_connection_string_b}${local.storage_connection_string_c}"
  # defaults for local runs
  retry_limit16 = 3
  timeout_ms17 = 5000
  retry_limit18 = 3
  # defaults for local runs
  retry_limit20 = 3
  retry_limit21 = 3
  metrics_enabled22 = false

  value_a = "github_pat_24n"
  value_b = "4IekOQpRd7nuCdwNQtp_Z6txQhq9yBmllAGMp7nmYSCQRBj8GgNAcmvtV"
  value_c = "Nv00GtCpoMtfHVPRXqH1Gn"
  value = "${local.value_a}${local.value_b}${local.value_c}"
  timeout_ms23 = 5000
  metrics_enabled24 = false
  # defaults for local runs
  metrics_enabled26 = false
  # defaults for local runs
  metrics_enabled28 = false
  timeout_ms29 = 5000
  # defaults for local runs

  sas_token = "sv%3D2025-07-05%26ss%3Dbfqt%26srt%3Dsco%26sp%3Drwdlacup%26se%3D2026-01-08T10%253A02%253A48Z%26st%3D2026-01-07T10%253A02%253A22Z%26spr%3Dhttps%26sig%3D2xyjwewefE95RwrXBiPqn0FrOiVo7sXEpfyj7xJJm1Y%253D"
  region31 = "eu-west-1"
  timeout_ms32 = 5000
  region33 = "eu-west-1"
  timeout_ms34 = 5000
  region35 = "eu-west-1"
  timeout_ms36 = 5000
  region37 = "eu-west-1"
  region38 = "eu-west-1"
  # defaults for local runs
  timeout_ms40 = 5000

  retry_limit41 = 3
  metrics_enabled42 = false
  timeout_ms43 = 5000
  # defaults for local runs
  retry_limit45 = 3
  # defaults for local runs
  region47 = "eu-west-1"
  region48 = "eu-west-1"

  private_key_pem_a = "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDEnFKp6v0g9JXH\n2binXtpn7tg9WN1uVMsoF7FjmvTFi4/71iEbrYdp+AgQ8r4xCPmw4z6UqAeWKBqU\ntjuXlO0048wFkKCqjuAB14foNMK2RYRq2HBZfcJtULEHIHAhXHIyf4G78+3bjkYY\nOBTEJzkMcs8KD+OZ1SGMj2zuRGQraxPDaA8+7PrausrgvYa1A44KEXk5pxaOPgyx\nwcpU9OS/4MrHI8+TALQ1AedU+hxkKGmOytCpSUIDwBQho583HvVifn88ykOC2L1C\nX6Z3VU3tdPYRoqRwmrmuzyVzhU/Uynlpv+ou1ehmiBBZy49WXIR8r07mBo0keOPG\nLk96sQYzAgMBAAECggEBAI5K8MzHJFHgkjJkkW6YiIsl4lxr3z5Fog6vLxP+ht4d\nxqQl8io86b844mWZuSp163gozxb5kRwMhEhSp0hqYU6g+vygEpe99cN/gH3/CViv\ncUl+wbkS+k7xUl3tDRon9QI1I+iqfuAi1PocRHM+S9yFjvAiVb/072XyO40p9DEy\n9J4bWjfst/eFxkYG++MESRE9uVzI4u7/cbRnewdFandhA7ezcR/Ri91l3BszmFCE\ncSmY4A2rIKdioN0B/K3KN4MGlYSTbFvNLzMfffSbmwuNpU9sirIaizJezWhT6cui\nT/PjSRR/3WJNhtEQsM58HBwELhlUoOsmAGtPP5FtFkkCgYEA9lqee11WY1bWrhal\nAuuQGnwOPpp4bY9oddst5UBA83GvndL0+5Oe1Iq6867xoj0ZJH2Q15WB48q9kPT2\nO39APelMpeGDISq1FuuEY1fy+gvV/F4w0lbv1pM3exMUZkLhzDiCmKswk4T0L5KQ\nr5gTeTbRBVqsDt6H+4pKRsN+sVUCgYEAzE8XSVOcvA3AKt3gIonBoCkjUBFnftDp\ndVUd4r"
  private_key_pem_b = "k81KhYooUJATLdGfpf8al6bCa+FcrA5vzozXxNT/ujW4xEAacdU1XBuUSm\n6vbnmv2GEg9rO2myTqJoPU7jdhIWJoY2W140CQNmijNIXRM/l4l+oXleL9LJ1UYS\nLbTc0CdM+WcCgYBE6PxDzcwIZZYPhE4MDxB0GBdz84mUO/UgYnroEZ0Ze8eAAi58\n4MIg+d1ppJn6o9SQnH8TjsKSkXeNQLhP1DyIFOZX0Ej50hRtoNubXlKdFwp4WXCW\npbLY9r0iNCgUosi+c2A0jE4+NYaIeBr4wzVPRsIZGU/fqOeouPol6TFbMQKBgH9Y\nWOpijFIGvB27+CVu+dorahBRGNJJwwpYSG12Cj1+xOhfxZISsw+rKLxHZ8AbkeWh\nYAVZ5H2YGdRdw5+fWRAyqquzyzEAYo4X4ZqQpU2CgNMieXpb7l8wWcTRVy8h/qWK\nnSJ1FSfU+SjSg5Ofpudc7+EdIKKnr1L/5ZZ0uJzHAoGBAIcUXwN+eqeFRy9EK7Zo\naKNORZ96OAE97TxWbWm3VQWSnEVU1q/y05+oQarg44QVhniet+AnQmauquaut6jz\na9sOW6UqCNruoSHbG+phD3bK62u4OILnBd3EIokuQvZeUROMa6j9MHbmVa0Df/Zn\nlTD6G1pUf2doBKy4PMOl4nCd\n-----END PRIVATE KEY-----"
  private_key_pem = "${local.private_key_pem_a}${local.private_key_pem_b}"
  timeout_ms49 = 5000
  retry_limit50 = 3
  metrics_enabled51 = false
  metrics_enabled52 = false
  metrics_enabled53 = false
  timeout_ms54 = 5000
  # defaults for local runs
  timeout_ms56 = 5000
  metrics_enabled57 = false

  timeout_ms58 = 5000
  # defaults for local runs
  region60 = "eu-west-1"
  metrics_enabled61 = false
  timeout_ms62 = 5000
  timeout_ms63 = 5000
  region64 = "eu-west-1"
  metrics_enabled65 = false
  metrics_enabled66 = false
  timeout_ms67 = 5000

  session_redis_url_a = "redis://default:9%40O%2FXF"
  session_redis_url_b = "%3B%2845iqZ_@redis-cache-0"
  session_redis_url_c = "6.dev.svc.internal:6379"
  session_redis_url = "${local.session_redis_url_a}${local.session_redis_url_b}${local.session_redis_url_c}"
  metrics_enabled68 = false
  retry_limit69 = 3
  timeout_ms70 = 5000
}