terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  metrics_enabled2 = false
  # defaults for local runs
  region4 = "eu-west-1"
  region5 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit8 = 3
  timeout_ms9 = 5000
  retry_limit10 = 3

  retry_limit11 = 3
  timeout_ms12 = 5000
  region13 = "eu-west-1"
  region14 = "eu-west-1"
  region15 = "eu-west-1"
  timeout_ms16 = 5000
  metrics_enabled17 = false

  line = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"quartz-search-704196\",\n  \"private_key_id\": \"7ed5f6eaecd847d570e6e9f9523a28eb8c7cc913\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDW08H/f36f5Zko\\nLpMVlQHz1a+ZOu7WTXDWu2qJ7BLtss5vCV2GO4RfXnfhB50VmDWufrh0rgly5iRj\\nEGFO701W8Ss9tlqG6u4lDZ1NBeW4VWeWUxDu1MsiKRWGzNxn2x5/98S0vNBxCc4j\\nIasUmVJT+giTccjYHdpnRPPtPQU7pOuNTxxxdAMhrDpWLDHgnNtG96Avp4IM9NeP\\njW2/Ry59cz9BJksRA0lavNZE8RHsmxUYExHJLnr8wmk2nFY5stQpxNA1OEZiWLfR\\nygC0KQ3nNgKQPHDxOl84iDj0Dk+wEdtuNVB07nDbMFMnt5fs+4uElyuNZUqUewUe\\nHz0oPAUfAgMBAAECggEAP2zTqPBmXST3W/KsQEH3Cpt7NZ09qI3Ck9NPeBr316/j\\n3MqCD0CBK3sDn6+UxCxlJPiK0wATEBY8hfbvE9P5HIMlhhnRjmXMG6pyV6w3D34/\\nkBVEOY8fzh0dGuhe5la+IX/wVoAsdkMz1hF5piJCOULnx0hfyNa/hZ/I+LD8W4gh\\n0vGAoDlJNa6Dn//3Tz0E73auENvATlyI41VHfHlokfFT5cmkzq7N2zLabYL8L/Sa\\n/9nV3G0VeHESDyODfvS5UPiwD/35NcaduGobcraxhzDabBX3QteQ//L9aIXHrDQA\\neLQzpkxhdl9hOgS2Y/4Sc2MmWn+xReueee/aVSjOAQKBgQD2Tes22RtZEj8xlD3G\\nMJ/poIZ4OWdfwFQWPzdrB6VOap7eZnAcLIsEJdGzCVqO+Ij4HxPP6vJFcyzpDZ1A\\nbMXv/PFkypCC2eGguzqqFIz+jPZNGqEFZQlATUlngJ5XwZYHPUModBK4k6u64+bA\\nuoE6YkDNAiMVqcRs56GPA5cqHwKBgQDfSKJWiR54WmT8ZK/jctuqooSBa6YIygRa\\nK1qky897FEyv05zkOj/SO3VS1PPHRv1yjkR/RKQmikcuhjLmuDdqfyxlM9O2n44U\\nGPvAkFAnCXUZgqyCcG+ta2XN3zLXG0YXGj8Wfhlq5YHf4/J+dosdLzq1GoUC5Zgs\\nC3yobWXFAQKBgQDvdPN/wHVBFGdRqUChhTaC6Siyi4R/57kYY99Z8/X3ldrcd5T5\\nHykMIESOHkLniqOHLpeRZWaitIXuEelW8ClD15NMHU9/l5ovLLetEQu+kocGkSQI\\n3aCv3jPGJ5pJ0RAt+5ZmJurofdDQgq8donTusQU1CqXXctRf2JYONzxomwKBgQCx\\nHnoAMScli3c+K1THFS6hbee0jkMYB8BqEqgFv9LnLFQkybVT6c0EpLvNqDV056BX\\nBfnaBwY7uEb85eFs2cbDyPvbj8Aqxui6kpLpztB2Fu93/AuCMVS1eVM5ewtmTTFN\\nVDmlSwQ4orRiePy8SqbR0Mw+KzpF8QDEN5x8MsOfAQKBgE+s9kYlhzMhqSCzJf3P\\ndeEkg0f0lERkKus0KFYhfqXNWAbWf389euTaxuKQn8CenW1rLDvq+c/DFiO0iyrZ\\nAQVrImwpqc+m5I+kNTeTvRlkMS5Y6O9diSGFVy9yfZC+tT/FNq2Fc3hy98Fq+WEC\\nZhnvvbpPVSqCFDpW6XR4fG3v\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"bq-loader@quartz-search-704196.iam.gserviceaccount.com\",\n  \"client_id\": \"132198534087203833859\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/bq-loader%40quartz-search-704196.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  metrics_enabled18 = false
  timeout_ms19 = 5000
  timeout_ms20 = 5000
  metrics_enabled21 = false
  timeout_ms22 = 5000
  # defaults for local runs
  region24 = "eu-west-1"
  retry_limit25 = 3

  hf_token = "${var.TEST_HUGGINGFACE_TOKEN_RO}"
  timeout_ms26 = 5000
  metrics_enabled27 = false
  retry_limit28 = 3
  retry_limit29 = 3
  retry_limit30 = 3
  retry_limit31 = 3
  metrics_enabled32 = false
  retry_limit33 = 3
  retry_limit34 = 3
  retry_limit35 = 3

  backup_hf_token_a = "hf_uazyhZCLuYBCAs"
  backup_hf_token_b = "maymXzjizUfvTWuoCBhD"
  backup_hf_token = "${local.backup_hf_token_a}${local.backup_hf_token_b}"
  metrics_enabled36 = false
  timeout_ms37 = 5000
  retry_limit38 = 3
  metrics_enabled39 = false
  metrics_enabled40 = false
  # defaults for local runs
  timeout_ms42 = 5000
  metrics_enabled43 = false

  s1 = "0x7.M@19vH4XcC"
  metrics_enabled44 = false
  timeout_ms45 = 5000
  retry_limit46 = 3
  region47 = "eu-west-1"
  # defaults for local runs
  metrics_enabled49 = false
  region50 = "eu-west-1"
  metrics_enabled51 = false
  region52 = "eu-west-1"
  retry_limit53 = 3

  region54 = "eu-west-1"
  retry_limit55 = 3
  region56 = "eu-west-1"
  timeout_ms57 = 5000
  metrics_enabled58 = false
  metrics_enabled59 = false
  region60 = "eu-west-1"
  timeout_ms61 = 5000

  mysql_url_b64 = "bXlzcWw6Ly9wYXltZW50c19zdmM6R1I4MDYlMkJkTGp2XyUyNk91JTdDZmFAbXlzcWwtY21zLTEwLmRldi5kYi5pbnRlcm5hbDozMzA2L3BheW1lbnRzP3NzbC1tb2RlPVJFUVVJUkVE"
  retry_limit62 = 3
  retry_limit63 = 3
  # defaults for local runs
  metrics_enabled65 = false
  region66 = "eu-west-1"
  # defaults for local runs
  retry_limit68 = 3
  metrics_enabled69 = false
  region70 = "eu-west-1"
  metrics_enabled71 = false

  gcp_api_key = "AIzab72eWyRSe6q92r3EveHWDqCsB6A9iN9DshW"
  retry_limit72 = 3
  # defaults for local runs
  metrics_enabled74 = false
}