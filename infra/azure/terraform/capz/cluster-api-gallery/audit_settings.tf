terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  retry_limit2 = 3
  region3 = "eu-west-1"
  timeout_ms4 = 5000
  metrics_enabled5 = false
  # defaults for local runs
  region7 = "eu-west-1"
  # defaults for local runs
  retry_limit9 = 3

  gcp_service_account_key = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"falcon-ml-554217\",\n  \"private_key_id\": \"e94bef881f0404ee19cea32c38ee7be7d3420e16\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDrlOG48cYadEsl\\nbwPD+NmHn6FctLCYFociJ8dPAQF2lpkmOxPIC7Ga4+FiHkCLTH+/VFoagSMl5svq\\nwKy2J13EC5cjAhEjTrpNJq4JTQHDJM9recAChvFe4GVHsQBhaDaMK5juEVtcBbKo\\nbQhSykzCI9U/3d7LJq/g4AD4IOMu0iqMAzjnWApGisfqsA/BFo5HCOMy9S3JzWg8\\nIZdO3TuEak/PLa1Ou+qQRFc8zkOycGip+Gen5/KRcfNMmStBdvVZpN5V1GXXhjPe\\nqeetmuZ5OGfEQ1GvusuB8WVn7N2Hx6UA/QhHQ6vMnl8yGAQ2zLfacvutcGXV885S\\naSrD1UqLAgMBAAECggEBALM9QIxdb7Oa/b3KfFvzj1ZQDw6g76eXpFNJXqxugHWA\\n2Z8r3b4bn5LQhSAJEmSp3JxvCmsWC+7/bfD7jay9wOqzQtfA79ckRD0FC+9JpuiZ\\nrjMAnCWQFD9yjbyBIF/8UVxOo3mmvRMDxs28v1N2VfZ0GwEPxz5b/f8jj7k6FH/+\\ns86wE4zxQfdqjJtMgdPCjLmq+OVPVEYzdhRa6h5K1+Jde6YqOf2W2U183RSFWokP\\nQBGAR/UQUOIcAqyzyrSJ2TglFrn5C6tp9pWMKdsd4IBqOqT5Rm2OjQA3Piq+pMm7\\nteW2x+AXow/BnThGp9Tn3I4GpoXhVVo8CS8KdFMilfECgYEA+7/71rYgIszTv4Tq\\n4/TmXR38sGtl7MF2urVO8ie9aYK02ZiEij8Z6zC7FR0VRVui7LxVmtJVtWDl9rl9\\nf2EM/RQJzFKuZRIHOLh5fXQ+eSN8LM4B+r0Q+SawAxKsQqiXyaZdifCCVU43b7Uz\\nIuP0HZWlcSsA1DgaomoXNMtVgHMCgYEA748FdQIuWFQ9H89GUrJzARlmi3bGHRoF\\njEDyvaq8fup1u4Z1y6TtWx9UI2jyllIceegewoSljGvoTvun5WWikFpwLld9+NJS\\no1vwYCo8yay7wfdhSCBwVnuei4DPjiHcSqH6WmvuPVhW++xTEnV6GkRLJ0kqgQ+6\\n71HqFNQb/4kCgYEAz5cCuo1ZuHiADwgyjKCQKK6mhG87D9yD4/fHzoSYet2N9XP/\\nruPToo1/ZyyhMp0anu26BT118WeimS1hX90OUc3pOnPfXHZeQBZWD+3/6fIp3eRN\\n24115o1RTGdkZl8RMvWdYjZRsrgZnGKldRrVXGPelY/pUhWlWNH0qtMUgSMCgYAm\\nNnQyY/SsllNhvZiEHH8Hz9txp7KWdc4ovzt5UcDbpd692Qb1Qwuxm1+6fkUkAVkV\\ngRdXA/28VoIqBy6TAxFZYXO/kKlBhZs0/7dqP5KOwQT6PdHAxZvlz7ZMnnF9RJ11\\nMj1TKyBHnM3TRbFCooalpfsu+xbSm4XAIxrp06PbsQKBgGsR8Vyb+CjO7F+bxjPg\\nbq74XD9nawVqZjGMUNFAVNM3Ltx2PRVKb8qGGyBGmvH7LELenVlEbEayaXKZTTDx\\np5QuD4kL80DygQ1KYoXz/DErA6SRHzrH/TY+cunB5EX4Uulg6fU5PINMw7+THlUc\\nHHQ+RtaeUhg4TX47RGw91Af7\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"ci-deployer@falcon-ml-554217.iam.gserviceaccount.com\",\n  \"client_id\": \"108874841336510287132\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/ci-deployer%40falcon-ml-554217.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  timeout_ms10 = 5000
  retry_limit11 = 3
  region12 = "eu-west-1"
  # defaults for local runs
  timeout_ms14 = 5000
  retry_limit15 = 3
  metrics_enabled16 = false
  # defaults for local runs
  metrics_enabled18 = false
  retry_limit19 = 3

  retry_limit20 = 3
  retry_limit21 = 3
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  retry_limit24 = 3
  region25 = "eu-west-1"
  timeout_ms26 = 5000
  timeout_ms27 = 5000
  region28 = "eu-west-1"

  # defaults for local runs
  metrics_enabled30 = false
  metrics_enabled31 = false
  region32 = "eu-west-1"
  # defaults for local runs
  retry_limit34 = 3
  metrics_enabled35 = false
  metrics_enabled36 = false
  # defaults for local runs

  # defaults for local runs
  retry_limit39 = 3
  retry_limit40 = 3
  metrics_enabled41 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit46 = 3

  # defaults for local runs
  retry_limit48 = 3
  # defaults for local runs
  timeout_ms50 = 5000
  # defaults for local runs
  metrics_enabled52 = false
  timeout_ms53 = 5000
  metrics_enabled54 = false
  region55 = "eu-west-1"
  metrics_enabled56 = false

  metrics_enabled57 = false
  metrics_enabled58 = false
  timeout_ms59 = 5000
  metrics_enabled60 = false
  retry_limit61 = 3
  region62 = "eu-west-1"
  # defaults for local runs

  # defaults for local runs
  metrics_enabled65 = false
  region66 = "eu-west-1"
  retry_limit67 = 3
  timeout_ms68 = 5000
  timeout_ms69 = 5000
  region70 = "eu-west-1"
  region71 = "eu-west-1"
  retry_limit72 = 3

  region73 = "eu-west-1"
  retry_limit74 = 3
  retry_limit75 = 3
}