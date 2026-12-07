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

  admin_password = "saffron.pine.maple46"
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

  gcp_credentials = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22willow-data-632316%22%2C%0A%20%20%22private_key_id%22%3A%20%22898f12c0adc4a3e9c32bc17554d1eb0d61b85985%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQCa92HHTsESGQZX%5Cn7PF61mSkO4TNmLAoYeOG6zDXrGUv1fe3ze3%2Fc%2BZBNL1lM9cRwwyKuotHd1AuQGCo%5CnwLJqeHpJgabLmJt07cJfvpp9cZVLCAc%2B56IxxRxoICFLo3BQc6p2reKTKP3fJirZ%5Cnk6TWZSL6IYrePP4ptcOZfr%2B42jyPvjRZwvT6oX4lGDqPb3y9QxGK4%2B7X%2FaeDWa9M%5Cn4Oo3dqdcivjCitnPfzfjLwbRZVJn9YbyO0kbPDFNT2ty0%2FxPX6edfkB6I8k0tZlu%5Cn%2Fdj2oscSf%2By3d6WsEKj042XyOqRadhu%2FO5YaO7QtBspNF8qSCwwBdT5WTA4J8D3k%5CnTTKNT1uVAgMBAAECggEAJgDU8dPWdWG9tIJfFgjN1ZjjEKiJSt32tnenGr0kc369%5CnqU3PN%2F5sUUFl0RPNgoWa5cqprXUNLMqM6dWX65RwKOaqyPM77IkCSgisSmc4fZYS%5CncNLNa%2Fcy6DY49Bu4x4IWI9Sw4%2FYBjGAH0iPrIMjcswrWy3mZuxDgTxxOWD7s6zMQ%5CnYmxOC689TcMZMCdMExK0wFaFQyeQY%2BK9soU6uQtRC3bYHN4mM66jeOUxHc6cw6MM%5CnYSwLzbmz3c6foDXqIBwXUM%2BYPLkcRFpQe34ueLAVK5NrKQZDrFggAjIYk8z8xTKF%5Cn8iMtH%2BHMHyehAf6OL38MhDURvtEowZ62kJu5q%2FvJYQKBgQDHbCA8ezG1wsOSU962%5CnZd987poXD827nRm7nOHI586L7f9UrOUD%2FyxLn00Wfsg9dC5KSUtMqSEKKncLgj%2FW%5CnubtYZT9cPtq%2FM%2B1Xgsr%2Bz7MEmW7UA%2B32Lxnyb3bLMcocBbnATnq0oKZCR4j4i7pn%5CnSXixeaTjOwQpwgJOgQBikNi4gwKBgQDG7nPymr%2FKeH8bX9%2FW3nsHoNLdXLCQ3KSX%5Cn%2B%2BVvEaGTO3L9mzfx0YVltcqWcG%2BMsonxyxS7r09%2F9dLvsg0qNA%2B9PPpRv%2Bo3yiOL%5CnnDIvCUTqK%2Fbd4wuV9hX9lpfip2AV3fxGd98Xtb8MtF9cn9vKyO8vBrScCD99BWvU%5CnYl8gJGNwBwKBgHh7yCIiYA8rg5MlntneRJ8rXOdwAeFG8iQajYMfIfgCq4%2FSAW9f%5CnvLhXn3Bm2r3eMpVpINhJGpAUxeWrJLyrbBfk29n0k56PVebYO6Klg8fUl1P6p8tj%5Cn%2B64wT7pF85DomKgqAhKdOLW0mHlpmg4LIqM%2FFjK%2FFi3QbCpX4A6s6nLXAoGAKmhc%5Cn%2BWP57NzBJAHNQw4MpjSnnx8KWOdggzHk2Eem7S8oNV4oj%2Fl9eZBGjsmLTjAlbhE%2F%5Cn6z7VMM8j14taeRu%2BGzZrmo%2FSC3ChITr8C8DrGwyiRO0I5EAgsf2vhVbvCdpX1GHr%5Cngi9xefDdv24oudMaAiloyTaM6kcElLMf2kdHl3MCgYBYNaHD%2Fw2KidY2sNcjsxxF%5CnBRn3NOakCTONg3tiiAe8xTYchc%2Bb7Ewm8oANACZMAnn8k95Y2yHF7wGARBjAHWI7%5CnhNp2eucKaIMVoosdyKnuqEb62TL%2FJ0p0Pb77zulLKhvm7JPJ2BmfsksTpcLPuWCE%5CnlOI1JMuAV3eWEXX3iKoj5w%3D%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22etl-runner-xpkg%40willow-data-632316.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22149487732698095592938%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fetl-runner-xpkg%2540willow-data-632316.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
  metrics_enabled66 = false
  retry_limit67 = 3
  region68 = "eu-west-1"
  metrics_enabled69 = false
  retry_limit70 = 3
  retry_limit71 = 3
  timeout_ms72 = 5000

  slack_incoming_webhook = "https://hooks.slack.com/services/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"
  # defaults for local runs
  retry_limit74 = 3
  timeout_ms75 = 5000
}