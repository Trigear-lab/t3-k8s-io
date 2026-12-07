terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  # defaults for local runs
  retry_limit3 = 3
  # defaults for local runs
  region5 = "eu-west-1"
  region6 = "eu-west-1"
  metrics_enabled7 = false
  region8 = "eu-west-1"

  slot = "sv=2023-08-03&ss=bfqt&srt=c&sp=rwl&se=2024-03-07T01:17:45Z&st=2024-02-29T01:17:08Z&spr=https&sig=EXAMPLEjIlzZDSampleSignature0123456789%3D"
  timeout_ms9 = 5000
  metrics_enabled10 = false
  # defaults for local runs
  # defaults for local runs
  region13 = "eu-west-1"
  # defaults for local runs
  retry_limit15 = 3
  timeout_ms16 = 5000

  timeout_ms17 = 5000
  metrics_enabled18 = false
  # defaults for local runs
  metrics_enabled20 = false
  metrics_enabled21 = false
  region22 = "eu-west-1"
  retry_limit23 = 3
  region24 = "eu-west-1"
  retry_limit25 = 3
  region26 = "eu-west-1"

  id_rsa_a = "-----BEGIN RSA PRIVATE KEY-----\nMIIEowIBAAKCAQEA4w2FVgT+urc52lREneFbtp2A/S8DVRrA7lbQq67LV3I+zAPv\nj0Q/1N0Z0nGrxnZqWwzbBA7F0njkuv/6i7n3VNUnY/VL2GEiKoFVgBU+bMOZzlVL\nV+kwTXGcGpQBeP0SQ0CJw7+sYdMA1mA4PFQWSkyKd4pPdAY4P0Ki7iGIW2Z3Hu9L\nvQwaeklGs050f44+pJ76OhkWCqWp8EH9siQM5RiqxPPfAbsFvdP1VDB3hVNC4T8L\nmz0lVsvSFKXHf0m16teFe587PId0nuM0pOd3+olC/9kChLPE+AiCD6gd9IPyRb7K\nghImJJ9jF25wRg9FURnVNRXf9ecfTmiXBDRaowIDAQABAoIBADDk+36vqq9Iv8Od\ne/1Hx3lG570d/6i3Dy8EMQGXraBSMOW8Pz1p5BkR1/qykdw2KecbmJqCF+WgNRl0\nAF9Ql8uD72yeKUwadsISgfgIGx5O7PM6+POges9ilMxAbSTB0sn6vvAReazDRJ3l\nsJaFQRuU6gieF0gUAs7UqcOAIx4TReJkjr0GaPM5jbsyqa4HF1gJ5nb+xf5tP+Nj\nEL5AbwPekQvVJtH3C3X36BVc"
  id_rsa_b = "mL4qCH0pfcB7DoN2g6XVNB9OqmDmdqHo7bCaQwPg\n3oLqr42JAZ7HUefWfR2cPlMLUTEY36bal7V+bT6vFv5DQQ3ncUsmFT0/l/OZKJdq\nlm2bP+kCgYEA8zbkz4mirOnNOPl3bIk2YM2H4HiC9f/cLoheUk86LYkeJXmol70p\nJT7gOpaakSzSNbwnfy+ieSRElNS+9zD624suomcBiiMue/HqziKz2F86e/g8w8Up\npNCNYC8iHv6PhMMTMq8cHR9Q+wN0ygmbVWSR6lM3CjlDzOARBcPIe20CgYEA7v0h\nAwULihYEWmfAoZuYsI/oPNbp9xkc2DaNH98JoSwZMh5AJav3YHNIJhosorDBga+2\ngTqYYx9x+l0bzKaPQNUUC1x0obUOY7aRb0YVnM8oaPaUH9qmkaHFCHVq1k2Vp4sC\niuzqfDiwWLUoFInTfdEm4iIWLJ7jNIbq5cug1E8CgYBkqtXuKPPSSjuNV4RcwjZl\nvux8tqTOGYcTI5KW0wArlNOLg12K4NrE9c9tsKRtbnXbk/NtK1Q+fAp+58fbHMTY\nVjWJNsVmXcWBu9IKXEbASjo00byk81iXRVMe+qNO3OKeevfZRK2ISEwGeZm/flZy\n89uJd8QSUT2E8UFad3zlyQKBgD5QQgtHhXq7wubPpqp8p5Nh8mvqnZaQNbUqhCGL\nRjeACBHJUXCBJj8/z9AfgwPokov+BNgtLw6pZE6jeFwkEbYV2OQdd0uyqc3WDJW2\n8GuymBbGNFkZ6dSPGZDbDMBT+nF1DXSr0XgST+jRU2IHjd2Aa2MLAD0iMJvBkf3Y\n2laBAoGBALYsREFEsaKleXz4L37Jsyi/QtPzHY6P4Vr3Bh7pCGpMs96R7ivLvh5A\n3f9yeLbGpnyUrbCm0REcm7v0zhb1zxSsqEzahLxv1f7rITGIAleqImGECM6ly6Ek\nTndnvRrrfZhSYs6UKj/vRy4TrnsKCMq0xy4wx2I1ClIHr6ZZ2ksK\n-----END RSA PRIVATE KEY-----"
  id_rsa = "${local.id_rsa_a}${local.id_rsa_b}"
  metrics_enabled27 = false
  region28 = "eu-west-1"
  region29 = "eu-west-1"
  retry_limit30 = 3
  metrics_enabled31 = false
  retry_limit32 = 3
  retry_limit33 = 3
  retry_limit34 = 3
  retry_limit35 = 3

  attr_a = "sk-proj-6L1_vtvfbZUa9AVTymIUy-WoDzvLAzrMKK6Tck7uilGrRmXgaHCtlbu1Dmrp7or1TP4o2nK"
  attr_b = "ekkT3BlbkFJSZE22Aym"
  attr_c = "iud3cmTAEz-9XIj6JU3NFNjcSKefQcwUyyf_8y_knUxn31MbKOoTE_obaIslsxKqYU"
  attr = "${local.attr_a}${local.attr_b}${local.attr_c}"
  region36 = "eu-west-1"
  metrics_enabled37 = false
  # defaults for local runs
  retry_limit39 = 3
  timeout_ms40 = 5000
  timeout_ms41 = 5000
  # defaults for local runs
  timeout_ms43 = 5000
  timeout_ms44 = 5000
  retry_limit45 = 3

  retry_limit46 = 3
  retry_limit47 = 3
  timeout_ms48 = 5000
  region49 = "eu-west-1"
  retry_limit50 = 3
  # defaults for local runs
  region52 = "eu-west-1"
  # defaults for local runs
  timeout_ms54 = 5000
  timeout_ms55 = 5000

  timeout_ms56 = 5000
  metrics_enabled57 = false
  retry_limit58 = 3
  timeout_ms59 = 5000
  # defaults for local runs
  retry_limit61 = 3
  timeout_ms62 = 5000
  metrics_enabled63 = false
  region64 = "eu-west-1"
  retry_limit65 = 3

  metrics_enabled66 = false
  retry_limit67 = 3
  region68 = "eu-west-1"
  metrics_enabled69 = false
  retry_limit70 = 3
  retry_limit71 = 3
  timeout_ms72 = 5000

  # defaults for local runs
  retry_limit74 = 3
  timeout_ms75 = 5000
}