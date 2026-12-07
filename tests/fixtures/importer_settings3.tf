terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  region2 = "eu-west-1"
  # defaults for local runs
  metrics_enabled4 = false
  region5 = "eu-west-1"
  metrics_enabled6 = false
  # defaults for local runs
  retry_limit8 = 3
  timeout_ms9 = 5000
  region10 = "eu-west-1"

  # defaults for local runs
  timeout_ms12 = 5000
  region13 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms16 = 5000
  timeout_ms17 = 5000
  retry_limit18 = 3
  timeout_ms19 = 5000
  timeout_ms20 = 5000

  azure_client_secret = "tm.2Q~2PyCWd8pj6ioIan2z-B75H1C3r8njbaHLR"
  timeout_ms21 = 5000
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  # defaults for local runs
  timeout_ms25 = 5000
  retry_limit26 = 3
  timeout_ms27 = 5000
  metrics_enabled28 = false

  db_uri = "mongodb+srv://events_writer:Xy957xTiiuAnK1P4H@analytics.sdyw6.mongodb.net/?retryWrites=true&w=majority&appName=Analytics"
  metrics_enabled29 = false
  retry_limit30 = 3
  timeout_ms31 = 5000
  retry_limit32 = 3
  region33 = "eu-west-1"
  # defaults for local runs
  retry_limit35 = 3
  metrics_enabled36 = false

  openai_api_key_a = "sk-proj-4GiKo0MlJ_NjmjN7v71TqFrM02xtX3lES_6zz"
  openai_api_key_b = "EmkIINCRQ6d6ms4tWafHW7Je0lNs73HROftr3T3BlbkFJF1ewdJrNC7T6uVQRrEqm4jRnE88ToMdo5Nn9p7F1cZw_ZH8ByUG"
  openai_api_key_c = "5WrPOX9gEqNuCHP5gLyTggL"
  openai_api_key = "${local.openai_api_key_a}${local.openai_api_key_b}${local.openai_api_key_c}"
  metrics_enabled37 = false
  metrics_enabled38 = false
  region39 = "eu-west-1"
  metrics_enabled40 = false
  region41 = "eu-west-1"
  timeout_ms42 = 5000
  # defaults for local runs

  content = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpAIBAAKCAQEApQhzPHSiV6BI9oVkjFt+hIHTBVMDVUuHCf6ioChhbVRyPqx4\nzMPcdbP+7qUSXokOqzG8JevcICqIntQe9GE7X1QtwTUSSiYEFJTSEDJsEjkrut3y\n407pZ72f9QQfSQUDYQSbeRKo4cqULKLyQzhiDfdOVuNQ8J8zV4/eYOuDPO/2uurP\nEcQU7ZOXpCcS9+av3mzluZ1kxYuijGkWcm/XaLypq1JDk/chZHrMfTVDaqEhLHqg\nmh1GEXYMBK4PVYX9FqFgzyrFrXoKDV3orWWichqU/90Qtj3ABlgi77DUUgnveP5c\nsD30idqLg7pWUggmdUk/rPMwn7RzJ24XbfM8lwIDAQABAoIBAB97azA/N7DrnL+a\nVsIHuizg7zZ2zY356HrZnoBa86r9jwWxtSGqw2WYvqsbxlNOZgP2auP5CHcCZimW\nYYlQ+xiGYGwZCbInamPat+/rDn6zdUoiiPEf3pqxq8/7x1QQpsJdNKN2Ec1w7a9O\nLlTwbpQnd0RP/OLKG+s6QLvQcaqv9b16XQ8OXOhvOp3xsGSXIhhr6ZB810E3mM2C\n07Cybio/Hk36pRJa64GYSCzRFUye5kXVIyB/MotS37ULgG6rG7GYbwjg7GCKA0Tf\nLEO//ip4XJCF+DAvQL+BAvX8iZsTyGPJvGadb+fh4rIcmMSW5PyesbDCfco/cNQh\nSlLZuOECgYEA0HC57tlckrqTQurp4/798/fr7p+qwKvJ61wMVwgMfRnYKbJGcbwC\nUnzgg4hrSlvGcxQcfk4+tZCfH3DbE60IjaPAK+OVp29xvfAl3o31WmMWPUHvlG6d\nkmepV267Q20NpAGslMmxPUJU4ZrbeeOJlwZZV+rwlIy7BYrJH5aTB5kCgYEAyrA+\nqorQg5NHsPe6ShPoOn8jGahqo9AQYwHDzY3ka54ceNMQGSn8eCeeBDa9O+Zt2TRE\n4xJdNlAoZn9dFrmTtOQx/rZDEArfom0HMyOmytBD9pULklm9En5AqV58mQ1WUkXt\nUXS+TMX9msHGRV763NhmFzFw2FerRFbwb6CUQ68CgYEAwDKRX8oRcEKVsyiFTnQ7\nmpBKfpe/jTVaVKllv4JucZQ5HAmEpy7jPUhkhSRvOftx+37Z3yUq8aRO9WDMwVHW\nBzSs6EtMHT3HtYoQgSyIxjWDtixsS4PLy8nF/hbemYefAlGA3xkzUvcs6XIvWi8T\nGa0DCOxbtb4mXS/h0Dy5ilECgYBnmBzvXXOlTClgMb1tDy+qdkCiZIncoANAFy7U\naKlOt8kll/qqYeNAJj+FN9UQQH30fdqXlFM/50g+2unhK4hq9Bb5cH5mPKiAg+ki\nIh6lmjyiUxtO+b7BLPYvmrNkJoTwF/1rnJeG9crgxhloa1scdR34zLQ4XtaSXz0U\nUKZ20QKBgQCtlbKXwiWPPkdMD/HW2KeM2YWk5I2fc4/fMVlHzBpXJ3Mwyq6CWQNz\nJ4fWYPPgYMFCSYABnL/7LPLBoiZQdaPBw6sntwY85oYhUyzqHemivHbBV8cBbk9/\nMB0XDEZA5DQzZ7LzKaiSIr46iMDHqEG2zmCjqhzbRDLtrORA8xXP1w==\n-----END RSA PRIVATE KEY-----"
  region44 = "eu-west-1"
  metrics_enabled45 = false
  timeout_ms46 = 5000
  retry_limit47 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms50 = 5000
  timeout_ms51 = 5000

  metrics_enabled52 = false
  metrics_enabled53 = false
  # defaults for local runs
  region55 = "eu-west-1"
  timeout_ms56 = 5000
  metrics_enabled57 = false
  metrics_enabled58 = false
  # defaults for local runs
  retry_limit60 = 3
  retry_limit61 = 3

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLnBsYXRmb3JtLmludGVybmFsLyIsInN1YiI6IjQzMzg3MTE2IiwiYXVkIjoibW9iaWxlLWFwcCIsImlhdCI6MTc0NjI2NTM0OCwiZXhwIjoxNzQ2MjY2MjQ4LCJqdGkiOiJiMjRjYTNlMi1hZjdmLTQ4MjItODYzNi1lYzk5MGIwNWVkM2IifQ.vKS7jwMaSJu2S5Up6O2iX-oNvx79da7ZzIBje77hZlQ"
  jwt_signing_secret = "9=ME7URSn03q$KWerAn$Xfj9f2HqoN4FKq5"
  metrics_enabled62 = false
  timeout_ms63 = 5000
  # defaults for local runs
  metrics_enabled65 = false
  metrics_enabled66 = false
  region67 = "eu-west-1"
  # defaults for local runs
  metrics_enabled69 = false
  metrics_enabled70 = false
  retry_limit71 = 3

  timeout_ms72 = 5000
  timeout_ms73 = 5000
  # defaults for local runs
}