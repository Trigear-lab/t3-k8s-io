terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  metrics_enabled2 = false
  metrics_enabled3 = false
  metrics_enabled4 = false
  metrics_enabled5 = false
  # defaults for local runs
  retry_limit7 = 3
  # defaults for local runs

  value = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"cedar-staging-377821\",\n  \"private_key_id\": \"8401532c057063d6a36e397fd9adf623ff1358aa\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQC6WGgX5IIvnD+z\\nN8vXc87ItoGdmqFQII8hZyHzTaE3RSFN2Rzws9XJFL2SCVg6mx/jLyNwpnPZNtAq\\nX1/rA0wgLImaqDsK/jXVoVOA44adYy2KynzBEdCOUzLA7r4hcJeMWsHjVAZB7e1d\\nJG48Cz5ixulwVrSOY7fp38AG/y9vH+PxH1ueuUo+ZbJPhmIPuoJKiy+4U5sXtavP\\nDaKpwIxnN0ThameUpxo9/RalGyAzRCH5X0u1RpfsB/lRk3bamNB0WPc9QkG1s5IJ\\nieVrLwEzZF0mNXhlV+qZOeJeyWWKrJ8ufTTXZu5UmQs7Xd0nUOecE0zRbj1WP1hU\\npE2JcAphAgMBAAECggEAAjKqv6VlV7RrF+0PjXIDPWDRtI8vWeeYaJdz0g/XV/SL\\nyQRHkBs+6UlCVyefD8nmnWJf86My+Jvp5qYLVpVKX5LG6LkVQTLwZZ2qg3mri82w\\nqtNql0hjglo+3gGy4mgWkYQ8hzblf/+TbibQ2gpz6OxZsoaDSK6qa6rE9BAseg4M\\nFFpVgSGrbOZKqrSD1lQZt9LvF816N4IYK4E4iVBghgi0GhhvwniowqyXN2HXgf3R\\nnMfTGR1Zl/P5PhXBKxwIQTD03sy1dRDypED5rMnLOf9l5ImN0yHlhxirOepzi9M0\\nnC7ppf0yZKTz4wbKzaWjEJHYReGvNPN6vh+N+G2a5QKBgQDmV7yf40dYJmIQEn6B\\nzdzmnIsMQyzTJg4E5v0IK+rsHEmkZBu1HlTyhMgZdK5SEUWwJSDVPh8dN0WZ6Fev\\n/mCm3jgTyoadhuJCbnucwRxSGpyX8kQYQF2JuqwcYP9CoY7rSSkSYfg+E7tapiiY\\nQ2mPXp614nok04vxzNYcdnBmKwKBgQDPGhOhFXe48VwzoFLfpZIVk/Pplr4fYSiW\\nJjJes9hUUSU4PDfk1OYdWLfXHN3F6JeUZ3kfDgXLvoG6dyTXdtANXMPOqi3P+Qhi\\nFbfexBSqh4ST4QAonEtMVrS+18+dBgK7tx8ztmT1MNrdTHSUjvn8b34+7k4ljBPf\\n33gN+aN3owKBgHblKrPM+PKDPXLWWP5faHqQqyU1N1n19p6JLGqfYK9nGowEMFkY\\nwvg7mZ2qIKCz0ajOQVhQrHbEJOUAjOKHBxSa948fpsSA7yEjLiMHerrWiaXUo1lx\\nP9bryBMN7jRSeBbyuISIlT5VqQttYN7XTRF34aw4rpt7pmy1Mn+WkwXpAoGAEhQr\\nrH8sQVfIfbU8JsvUUc/llfmTxTd9DIZvFTdL5ihjQGJ5Wp9/Kwaonb2mWnVwbgMO\\nXrihpuSNfJKUA78acGAts6fFcgdCRRWyRF8Hks9bsnEMy37BT/utsY8zT3jL2kkl\\nDyWX8JOAN5tJ/gHxLqko8yNobPyqa3udhlLJg1MCgYBBFO5RlXtWokj8d5mibH8V\\nJ7xYIOLm7nq46xb3RcbwfKu07cw4xBeml2H7ityG/dsZJ8nZtixV8u9sARLlZ0DE\\nmjm+77gzE4c/SlQ50t6yZx4J1eR2aSBJR83ttwR3sEyimg/QKWQ5snCxeAVGLbpG\\nkETebtd2v6ZOqm1Adj1awA==\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"pubsub-worker-2qwi@cedar-staging-377821.iam.gserviceaccount.com\",\n  \"client_id\": \"182722077260746111870\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/pubsub-worker-2qwi%40cedar-staging-377821.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  metrics_enabled9 = false
  region10 = "eu-west-1"
  metrics_enabled11 = false
  retry_limit12 = 3
  # defaults for local runs
  timeout_ms14 = 5000
  metrics_enabled15 = false
  region16 = "eu-west-1"

  metrics_enabled17 = false
  # defaults for local runs
  timeout_ms19 = 5000
  timeout_ms20 = 5000
  # defaults for local runs
  metrics_enabled22 = false
  retry_limit23 = 3
  metrics_enabled24 = false
  region25 = "eu-west-1"

  metrics_enabled26 = false
  region27 = "eu-west-1"
  region28 = "eu-west-1"
  retry_limit29 = 3
  region30 = "eu-west-1"
  metrics_enabled31 = false
  timeout_ms32 = 5000
  metrics_enabled33 = false

  retry_limit34 = 3
  # defaults for local runs
  region36 = "eu-west-1"
  region37 = "eu-west-1"
  retry_limit38 = 3
  metrics_enabled39 = false
  timeout_ms40 = 5000
  retry_limit41 = 3
  metrics_enabled42 = false
  region43 = "eu-west-1"

  timeout_ms44 = 5000
  region45 = "eu-west-1"
  metrics_enabled46 = false
  region47 = "eu-west-1"
  # defaults for local runs
  timeout_ms49 = 5000
  # defaults for local runs

  timeout_ms51 = 5000
  retry_limit52 = 3
  # defaults for local runs
  metrics_enabled54 = false
  timeout_ms55 = 5000
  # defaults for local runs
  metrics_enabled57 = false
  region58 = "eu-west-1"
  timeout_ms59 = 5000
  timeout_ms60 = 5000

  metrics_enabled61 = false
  region62 = "eu-west-1"
  retry_limit63 = 3
  timeout_ms64 = 5000
  # defaults for local runs
  timeout_ms66 = 5000
  timeout_ms67 = 5000
  metrics_enabled68 = false
  region69 = "eu-west-1"

  metrics_enabled70 = false
  retry_limit71 = 3
  region72 = "eu-west-1"
}