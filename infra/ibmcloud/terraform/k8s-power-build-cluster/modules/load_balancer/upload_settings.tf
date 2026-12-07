terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  region2 = "eu-west-1"
  retry_limit3 = 3
  retry_limit4 = 3
  retry_limit5 = 3
  metrics_enabled6 = false
  metrics_enabled7 = false

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJwbGF0Zm9ybS1hdXRoIiwic3ViIjoidXNyX3cwSjhlUzBoNHZQNmc3d2ciLCJhdWQiOiJ3ZWIiLCJpYXQiOjE3MjM3OTI1NzcsImV4cCI6MTcyMzc5MzQ3NywianRpIjoiYmQ4ODNlZjAtYmQzMC00NWRjLWEzOGEtOTAzOTk0MDg2YWZjIn0.YuLq_swu80tfLmhsbB6vCw48Vk3yWg07JDMwW_HIJfU"
  jwt_signing_secret = "79%5Euh%212KPSsBKTHv5%5EVImjJxJ47Sfi9vhx%24CanS%24v"
  timeout_ms8 = 5000
  # defaults for local runs
  retry_limit10 = 3
  region11 = "eu-west-1"
  metrics_enabled12 = false
  # defaults for local runs
  # defaults for local runs
  region15 = "eu-west-1"
  # defaults for local runs

  openai_api_key = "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"
  # defaults for local runs
  timeout_ms18 = 5000
  # defaults for local runs
  timeout_ms20 = 5000
  retry_limit21 = 3
  timeout_ms22 = 5000
  # defaults for local runs
  # defaults for local runs

  deploy_key = "-----BEGIN OPENSSH PRIVATE KEY-----\n...\n-----END OPENSSH PRIVATE KEY-----"
  retry_limit25 = 3
  region26 = "eu-west-1"
  region27 = "eu-west-1"
  retry_limit28 = 3
  region29 = "eu-west-1"
  region30 = "eu-west-1"
  retry_limit31 = 3
  region32 = "eu-west-1"

  hf_token = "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"
  region33 = "eu-west-1"
  retry_limit34 = 3
  region35 = "eu-west-1"
  region36 = "eu-west-1"
  region37 = "eu-west-1"
  # defaults for local runs
  metrics_enabled39 = false
  metrics_enabled40 = false
  timeout_ms41 = 5000
  metrics_enabled42 = false

  retry_limit43 = 3
  metrics_enabled44 = false
  timeout_ms45 = 5000
  timeout_ms46 = 5000
  retry_limit47 = 3
  timeout_ms48 = 5000
  region49 = "eu-west-1"

  sqlalchemy_database_uri = "mysql://migrator:2xYEqoY0ytKbvEjsbSmDjlALQxExOVo@mysql-catalog-07.staging.infra.internal:3306/billing"
  # defaults for local runs
  metrics_enabled51 = false
  metrics_enabled52 = false
  retry_limit53 = 3
  timeout_ms54 = 5000
  region55 = "eu-west-1"
  retry_limit56 = 3
  # defaults for local runs
  region58 = "eu-west-1"

  id_rsa_a = "-----BEGIN RSA PRIVATE KEY-----\nMIIEowIBAAKCAQEAvNu8ZLaXXUr5x7IU953hWxhRIrVTx3m+JneP7whzJVRU+uEm\nFFrp6lrniAsLA0XFqf9ElfVgxBUnWD1wWVz3agR8Gpn1RCeLbSdhk9zr00ZbZKtD\nXZgQ/0QxM1+7+mO5+jA2ejTFkNkmpIIlFWSepILBEeDpqcDCMiafK36d5EGDlRXt\n84PTNLjmbl9dqKtry3SoqLOBMNjsjSSWtwZ8AApncgG7ZfbuC0ZEKrYMow+D2mOG\nkk1ufPovqu+gRzC8lPdwDOt3q+FD1vkjr+eEu3/4FPKlWhmkTQtR3vPTqSvyaxfW\nrngpVSC07365ojy5zpm5Vh7hb73s7F9wJv9oswIDAQABAoIBAQCbTQaKuyuVaAYm\nlOZxCL88La7qn7mZGx+mekM+CPDHDaYj9+lca7ZXJRGn6YzQ0BtPQ76eof1EwTBt\ne3hbw/sgjzeOmHP765jX1b6D3PN/9SdKjRsEZ/vyLZ1X5a2qpT9V4TerHqIoDqmc\nNflQskFSfsNNdGoxUXVf0CqrlZ85Bsx916Avi7m71afXZXp2fb43r7JZTFA486DW\nQY/gr28MPkBZlnvoW/qEVjhH3ZyxKgmXbFRC0tqlnfzYAVdn47PM+bLPo2WTe8+V\nX7STpacZ6n8crK/WXzmSz7303wnl+v8eIPoAT90UhB710NmnAkLn/9Du9f9Y4qbm\nHC5Tr6qhAoGBAOicYXIZuPAPG6ejeMDEpIXByc2k2q2mczW5E8neYtHC+3w+6OyV\niEcd/71kJ1/IwtmllA6DfBOnL9vTlEERTaN+nmQWMMMH4791SN06+1A6yuCI9JIo\n1xz3a8PGbxIxWo5xWPKgOKPrfpddH3/GLhBMU5N1Jq81GAI88l1xT8ftAoGBAM/Z\nH/ZuDrbz6R4f+xsm/EEylh2ljTH9B+XdplPgHCbA3J7RBPuWATsYSkklRKURckEz\nNIlfLVTd1/8bQYiM/eQNaQcOIMXmFou6tiMjEy6Yc3UwAn/wfXNuR79582d5gThh\ny2S"
  id_rsa_b = "Scq8jDtduFL6oc3jf6rX85/B9tkcQd+bMkp8fAoGAX4pLo/fYtBEghLxqDpM2\n"
  id_rsa_c = "GBI+dw6tGwHw9DHuZM3IvOtfK+sS9Il+jedOcVW/rmHhVk/h/gwXXGMhDyNaE1eu\nEech224Z3SFSdAMSSHu/WXaseYkHGzlXEXi2dJT+bfSDg1oe9JjGat2BA16mX27g\n4KTY9wn5N6GRGOo7ihHOeQkCgYB/cfo4R4m8QtkJQMDfCEuayqLjcNSf9y/1kbBg\nM8XvOUjOFQpCHduJWb6LFU//CzCMrBIlvXd1V0YPRa4sRY+UW2iwC8iqsAfZC9aM\nuwATDSWWkKanvlWeBtv1m5hVNVq3sLdfZrDtlMiP7g7ITU/oqRwpFPc/LkYrUvzC\nR2QMLwKBgAvbpJNipcO3I2Wpo3K9E118KfZ9s76G+yA04T6+cjYcRG+SS26MbqS1\n2ATiR3YQMLGt8p9oUx6FczQMVxXSdjokQsJGD4M5mMDivjvCW4Bf/L0z6eHOUSyF\nmF7+OboCzL5G60cLBM92skt/THjlOHo4/XpziciCrpFs+yO7YLHt\n-----END RSA PRIVATE KEY-----"
  id_rsa = "${local.id_rsa_a}${local.id_rsa_b}${local.id_rsa_c}"
  # defaults for local runs
  region60 = "eu-west-1"
  metrics_enabled61 = false
  region62 = "eu-west-1"
  region63 = "eu-west-1"
  metrics_enabled64 = false
  retry_limit65 = 3
  region66 = "eu-west-1"
  # defaults for local runs
  metrics_enabled68 = false

  secondary_jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnYXRld2F5LWF1dGgiLCJzdWIiOiI0Nzk2NDgwNCIsImlhdCI6MTc1MTAxMTU4NSwiZXhwIjoxNzUxNjE2Mzg1fQ.SoowOKRDB6CSih3fT_BIVTWDLAjIqQh8L8TEDX5jbqQ"
  svc_jwt_signing_secret = "RbRn6GTDisNaEOcIfYUteRjTidXkSQdQMvPONNKebza"
  metrics_enabled69 = false
  # defaults for local runs
  retry_limit71 = 3
}