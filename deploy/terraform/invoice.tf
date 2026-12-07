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

  prop = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22meadow-data-264128%22%2C%0A%20%20%22private_key_id%22%3A%20%22a36c17e883ee0afe39c43d6f58c3e7bc2b1a7390%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQDwBuKZJw0r5HuW%5Cn6a2nCuEcZnIur2Nv%2F06HqizkzNV9rzFLEeRzGM31PsLE%2Fmk%2BlC5rtEnEFKbH3hzn%5CnIfPDIrwqHr9z60I3mrON8Su3iiSxSByDp8jtp5AgES1YG0B6cfrzcFbuQ%2FtbMnqv%5CnCUdv3LuE9kAwjhgG12FWuMP%2B3z36zQQBL9ulyQdQO%2FWjsfKEpEOYIiDcqFp8stk2%5CneqdrZHUehVnvyOQmcPLEb1ul9KOvcBvcNNifL6Ryo%2F7oxIo%2Bcr24wDLLrieVk9pr%5CnSpjGD2ds%2BvNZ7GaZSuE%2BqKOwqSOqzFqIgxGc5jJ6vO0EuBQJtH%2BfY8cxkPRdHWSq%5CnfbfJkm6tAgMBAAECggEBAO1GwSaJNjoXqh0rb%2BDbnmFG3MVN2EzU47q0%2FaBI5RtT%5Cn3rTJQT6OXLt9iWjX3w5fyevq06kkiSK3bXcHV0OlyMESmExtWo5BPhKpQIA17cPa%5Cn92UmrjhRFua8VEju17SzjFKu0SDEz2v94M27rITmffEYxae6MAJDVBQ4nngME%2Bci%5Cnbh%2BXb82fWiZpSKb5pMH8tG0toAdLVwgWUKQTeBR%2FL1yYrqx6OUE64BQY%2FCkUPfVW%5Cngc7taNboZgb0NpGddLfgHDShaGH9AEgGs1zoU%2Bm%2Fj7wV6K5cxKCxzJ47ofixrrIL%5Cn9GcPmdLgqvEbbTxn%2BI0H5eGlo6jnAjPI34nBD39zngECgYEA%2BhMt%2FF%2BvT3W8scVM%5CnwywyqFqcyGQzhiksCAh%2B8pCUsivUuLf5utEaJ2XlG90LI9asIEe628LM5NE5DMNt%5Cna2CmU%2FBywpHgcKAPrHoAHLvEnkx%2Fhk3MrZMVxXD4PeQLckaJZkZvo3VDguua8f1r%5Cn%2F5HJwGnZK5%2BCRvwZb9eUeZxMym0CgYEA9bbCdBUAuNmnXEWhVdWSu%2BFDAOb9Scg1%5CnT6onYKQgSP%2BigpTk%2BYHE1G4czuYgsH%2B4pTgH7vNQr8egpfRLaDdb%2BEcHFx1W8Le0%5CnGvYSzhidRUyfGMj9mAwiCqFYO0vEjdpqdYvVg%2BDMqrs2wY0Sy6%2Bvr0NHVStC2R5d%5Cnni5y0fvJjUECgYARjXcU18J%2BWU09TRPuPxPvLS0EA8R6DjnA9peyfuNw%2FhKYRJGK%5Cnw1KKoWRLaGB3y4GZYm%2BDLVEkXmsasjzj5IzIJ4Bml8ahIRr4iDepzKQoWEY7LwrG%5CnxCQrD5rc%2FTywcLMEMr1zQ6%2FRaKgfhCIodhsrHkLYBQIn6Vn%2Ft6n8PzREoQKBgQCf%5CnBS6Hzefvuf0UPIQTdutF6J1ighu%2BmnHWIvrlEpNKaxcTh6VAzPlDuheu10SktaQc%5CnWUzZGmNHv9x6SsZapilBX0Z5cSWJGHrZUBQPieKOrO3yLnHg60lEs%2FLUPU7xtz9a%5Cn36rJdL1AaXUgglp9tC%2FxL4uE1UCoH3zbGJh6yYdBgQKBgQDDQOMpkhZQlsU6Lhfj%5Cnk2R%2Bwoy6tpb9u5lfjlhhQzJTKs4wzCezhupWaDoyljZVEBtJcyXJ%2BLosTrMKyA5I%5CnBItuVpC6Mh4mP1PijgU%2B%2FAWQ4L%2F0B8G0rBK8HJSdr4iAvbKaNGqXKoKKR9n%2BFpUQ%5Cnzycc4f00k4jsBjteo%2Fm5bIFkfw%3D%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22etl-runner-uz4a%40meadow-data-264128.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22195249280655848075814%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fetl-runner-uz4a%2540meadow-data-264128.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
  metrics_enabled17 = false
  # defaults for local runs
  timeout_ms19 = 5000
  timeout_ms20 = 5000
  # defaults for local runs
  metrics_enabled22 = false
  retry_limit23 = 3
  metrics_enabled24 = false
  region25 = "eu-west-1"

  openai_api_key = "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"
  metrics_enabled26 = false
  region27 = "eu-west-1"
  region28 = "eu-west-1"
  retry_limit29 = 3
  region30 = "eu-west-1"
  metrics_enabled31 = false
  timeout_ms32 = 5000
  metrics_enabled33 = false

  gh_installation_token = "ghs_4WvpWEHLuCQq2lnrWK6a5ONbr7RK1z0tvGBu"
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

  aws_access_key_id = "AKIA7YFZVX6GBPVY4DNY"
  aws_secret_access_key = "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"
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

  webhook_secret_a = "d9faaffdc78ff7c9f1d328706d35cc03d2b1"
  webhook_secret_b = "ee568fa761"
  webhook_secret_c = "d392e2d2e85f778eaf"
  webhook_secret = "${local.webhook_secret_a}${local.webhook_secret_b}${local.webhook_secret_c}"
  metrics_enabled61 = false
  region62 = "eu-west-1"
  retry_limit63 = 3
  timeout_ms64 = 5000
  # defaults for local runs
  timeout_ms66 = 5000
  timeout_ms67 = 5000
  metrics_enabled68 = false
  region69 = "eu-west-1"

  slack_webhook_a = "https://hooks.slack.com/services/TS0"
  slack_webhook_b = "33KWGRQQ/B273JLNZD/SLgkM96nwkgNse8zzfKGWAqe"
  slack_webhook = "${local.slack_webhook_a}${local.slack_webhook_b}"
  metrics_enabled70 = false
  retry_limit71 = 3
  region72 = "eu-west-1"
}