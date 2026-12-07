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

  opt = "-----BEGIN PRIVATE KEY-----\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQC7Tlj2OuoFV34g\nSEAVRP7dLTM5wcPY0An3dTs/CtUFLjYCb2wamOjyZqaTOQql1Qm0Fe5KH8V/cMUM\nmSbKqh5cn/SCQlMAjQ66NG2UKtIF6ztiJfREOfJpmDG0QLB5OghxR0E8c0moscUD\nJzdDMKfToNtXeO/GjZLT4FfdZu4jnqR/4bITe0jqIesjtavz1K7sEHm8QP+zFOz9\nPCDLRbhJoeBc8sC7Gwv3AaHuXyTn1bgrJlfAgvHYi52T+f1QESzlWs2nwChnPJR0\nyLzYFLQvW3W+bmbFndVZdwtwa/WlC5Dyvt8MogA1HgsOwXw+f6NRmWg4BHLt6wit\nT2Vxn66TAgMBAAECggEBALEjIDkFcGpK2yn2ijxTOuC7LXXSzL/Px40yXix5twmm\nMUfOTiM9Nxh/gcs7p9k7B2k7UFbjgyjJ4mDOugPyLLKWR2ulA9BClon8qSD1+hfE\n5i0lDcQ0NRAt8duxTfPnsTJIG+bqdN/H9zTLMpUlf6JBvw4Tfld9bj1YLmBhRpeB\ngYmgnTMy2sNxfSPRg8fk8bchlsSzSz36Hnqr1WyyL+6C2wicoYCWiE5rGlPBTfs1\ndDFrst4sFvlc2mEVttjNi464xvenCxd8wuLnyzVy374CEAi9Uhhm7L5icfGN/mkl\ndv4LcUH4am+y74dQSHFKF34kQR7hHDq8HJ5FaepKX2kCgYEA8aP84f7B7ccMYLFb\nLCStvjMCGMT+qQlvZPL/Vsw1ePhRk/Cix7YPKPnLce5O85YLyoghviM8R+sIhYro\nK/FD182IaoWl+uPDJXluDhfSjDs5+nrDjUZfiDX/BpuAHnlQM2hM/ZIXUiV7yPPS\ny1fo3dphvzwchE39CzepL2ZiLicCgYEAxm/IhBTwSFrQpI7ZzQFYo6gvrLI00eJ8\n9M/HNjg/K6qRrDjuZAz4+2zJCrpSi4SJn8IN8i8I9Wr1R923WWujSYj2EkHxls73\ng23KBaVhoREOl8X8MvnI8EsexGSS4z9krOJgNJXbjEcdykwAsDVmRdFgpTEUiDYZ\nLBparVk3q7UCgYEAu1v6lUSSG4rNxx9dYQHjkWk9g/Uiu/Br5esgHq3h/DUWE85u\neMlqQcxFecZcgzRhWh1phGMPt3e+uMT2tjOw9eAQmP+drcXyJtlbgyPnhgHaN6P+\ngkkBg7zSS85AbeCEVgfWQnqHCJO1wh+D31T/Yx2T0tKKDe/md08mKHGLSNsCgYBR\nCNcesRpKweNQQBHLeRBEjOsjIAcX6uDSbINSrfeGEnq4lOstKmsG6a7T1bDdzrsQ\n5YMicni7F/mgZnd4ac9duTOb0xggWNaU8mG8moPa7YdDDZPnEUAweMzQsK2XZYzs\nWOmmr8ffai9NLGpfiv7/5fgMnZVf5o+zBfQftD5avQKBgQDqh/1jAXjMNHpwCBDe\nwcBT/D8gizUiaCq0RISIZ2ADmXT+t4gZbNp1IH6y2PM0KudxEIW1JuOWxsPFk3x0\nUnQ6E48WmM7azeimJMV+AnBTQc97fb5klDfWbk3V6T/qQDg0GixpJZBuzKYaC4pK\nczBp6TSFA+XnofGqxj9f/hbQIA==\n-----END PRIVATE KEY-----"
  retry_limit41 = 3
  metrics_enabled42 = false
  timeout_ms43 = 5000
  # defaults for local runs
  retry_limit45 = 3
  # defaults for local runs
  region47 = "eu-west-1"
  region48 = "eu-west-1"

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

  metrics_enabled68 = false
  retry_limit69 = 3
  timeout_ms70 = 5000
}