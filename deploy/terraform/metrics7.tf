terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  retry_limit2 = 3
  metrics_enabled3 = false
  timeout_ms4 = 5000
  region5 = "eu-west-1"
  region6 = "eu-west-1"
  # defaults for local runs
  retry_limit8 = 3
  timeout_ms9 = 5000

  slack_webhook = "https://hooks.slack.com/services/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"
  retry_limit10 = 3
  # defaults for local runs
  metrics_enabled12 = false
  # defaults for local runs
  metrics_enabled14 = false
  retry_limit15 = 3
  retry_limit16 = 3

  slack_api_token = "xoxb-1151271116781-7152194929887-QVYkGqD63eUJ8dedelzu5aCl"
  timeout_ms17 = 5000
  metrics_enabled18 = false
  timeout_ms19 = 5000
  # defaults for local runs
  timeout_ms21 = 5000
  timeout_ms22 = 5000
  region23 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs

  webhook_secret = "A53CE7B06E1F8EE5034BFDF503D0EDD9"
  metrics_enabled26 = false
  retry_limit27 = 3
  timeout_ms28 = 5000
  timeout_ms29 = 5000
  retry_limit30 = 3
  region31 = "eu-west-1"
  retry_limit32 = 3
  region33 = "eu-west-1"
  region34 = "eu-west-1"
  timeout_ms35 = 5000

  github_token = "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"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  region39 = "eu-west-1"
  region40 = "eu-west-1"
  metrics_enabled41 = false
  metrics_enabled42 = false
  # defaults for local runs
  retry_limit44 = 3
  retry_limit45 = 3

  metrics_enabled46 = false
  metrics_enabled47 = false
  retry_limit48 = 3
  # defaults for local runs
  metrics_enabled50 = false
  # defaults for local runs
  retry_limit52 = 3
  timeout_ms53 = 5000
  # defaults for local runs
  # defaults for local runs

  rq_redis_url_a = "rediss://:ZV%5BdO%3F4Ug%2665LkDY"
  rq_redis_url_b = "ObC_k_Gp4EZ9@redis-feature"
  rq_redis_url_c = "-flags-02.dev.infra.internal:6379"
  rq_redis_url = "${local.rq_redis_url_a}${local.rq_redis_url_b}${local.rq_redis_url_c}"
  # defaults for local runs
  retry_limit57 = 3
  metrics_enabled58 = false
  metrics_enabled59 = false
  retry_limit60 = 3
  retry_limit61 = 3
  metrics_enabled62 = false

  prop_a = "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQC7zkH1aRHpOWsl\nVvC9sz8hDWsxc+wFy9xOjKBa0CaPFDe3lV2flTf7cm0IILQRVxYhuDz/1GtomgSp\nH29T5Jgf4xFu4eYCD37TZwx74IXGb3pek8DtEAQQFuiVLPy+DXiOMKrWdLbZb1tt\nhJhjlXDa+RSvukgkKDJBvvSpHx69f/qRUMfj0+MHiL2yBBhe8eimhB3Gq248cObP\njlmaQtFGt8P5SlVWqa2pFXdK8uEpohqHkyzs2SuuLpth3F14YIo8l1rJPmiv9Qph\nTCCKCWdqkzayG+baKN"
  prop_b = "Vs+qPwx7cdRnM/DAGE79fGOLNFO0ErFtZFsqj2xpUeEz38\nTTpP/Z2dAgMBAAECggEAYX9voJ7+bGyhok3jRyhSIq+bsZ2zr0KpSaIZ8WtUST0+\nu7DwXNOTr5c04V5Q/RuP4suJ52p4pGIo/z/RhOUM0KkKON1PkkxHFCrQQVNLP7xJ\n8+WS579DzLKH5kHnqCbIKlE7r4ACGRmFhnKqxjAj2Zor0hrMLvErPhSLYW1FgSyW\ncVqPFF0orKOpVaHhK5d8aoYvS6iQZaCZadqr3xEkGVObE0bvJdwFzIcBDbw/9Vn0\nPiDXSA8FR4cSutb7K8C182sCV9Pm8mh444Q7UQAuZvoXCZ5p8ff48GBDnxq112UO\nYSvccTgiEXAyz25wmDU7GcAgg1TUcIEF7/mHydCXgQKBgQDonK55N7t9qWmKuyt/\nP2iNT6GrCqAXBB2lo5KENuvO6XLBgM3mQ6YNEjtZ3hGhJxZxoK/ocOsukIkDLRYx\nsfK/gmEbXR6+27t6nXRJxzn23Igf/pzY3VhNlN58yaU0qc6vmK1784EyoTfBvmod\nzIauF74iRkmTNrPGmiiTaihSPQKBgQDOsEh2sdeS2oyOyfJkm36sFTNCwMz8eaqc\nlNWidyTQMEqY4focA8x4FOp9s3K+HPEHzjjvtVSWfMoMRuju659bWfYJd3fwwDyy\nbf1dLHh6YWPpxo8+I+02zA3ycTWRr9+0+cohRpskSzPhmbVpLNf9RLjZR8rVTfxz\nUfwkjSYO4QKBgHjsApNHUrNXn2McO9dxihNz4xI8es6cOCFEcEVFG767gwluwRrD\n7g17fdkQ5U9GN5eoNen60XeqcV9yT8hTvmKqD3sfJH2JUuPB+JLl+48GQ8mGHdlq\n752dFy/9z2EaKTUFhKIcCvzb7FVOfHGzQgw8kX3V1ieuVzSWLSO9GurtAoGAZbZU\ngqyz9F2+i8oPkbj/ljl8l13/wkMxVYrcsu3E3PrWyvNxvHWWGoXYe3FihvIBHyE5\n3aSzcrcISxBeMq0bJ75WmIQFLyG6/Oeppj9rLnZcz79Z4G+Xnb6/Ik7Z2M7e3NWL\nxeJUGIE1j9CveImL5OP7v1lYFK"
  prop_c = "4jDLEMzwPy9aECgYEA0PNlytxRujK9SKYsDSNS\nYaAOCTmpSBUtpN21wRpH6LPbZIp+4BnGoWv4Q+D6oSq8JgOf7ablcQ7TqEHADoxF\nyD3Xx3f+G1uRhPpvcsvHqrenKSEfSTeK2Dlh1TniYtg+tIrfIoI/fXzg8ZPAZZDW\nhpqHyg2Yvyig2753gozZ8TY=\n-----END PRIVATE KEY-----"
  prop = "${local.prop_a}${local.prop_b}${local.prop_c}"
  timeout_ms63 = 5000
  # defaults for local runs
  retry_limit65 = 3
  region66 = "eu-west-1"
  retry_limit67 = 3
  region68 = "eu-west-1"
  timeout_ms69 = 5000

  label_a = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIL84RSUnc98njq8TA8cEb7WpRtk"
  label_b = "cERZG9ZftvzXQcde1oAoGCCqGSM49\nAwEHoUQDQgAExyZ8E+Kq3sK9Tts4GHpJHOhammfMToS1a0mnptA94+BLYfPhqaBw\nGeefwca4oXfOWj/wkJuxY/FphfbSf4P/Cw==\n-----END EC PRIVATE KEY-----"
  label = "${local.label_a}${local.label_b}"
  metrics_enabled70 = false
  # defaults for local runs
  retry_limit72 = 3
}