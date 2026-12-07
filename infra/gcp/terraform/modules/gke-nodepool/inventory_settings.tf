terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  retry_limit2 = 3
  timeout_ms3 = 5000
  retry_limit4 = 3
  metrics_enabled5 = false
  metrics_enabled6 = false
  retry_limit7 = 3
  # defaults for local runs
  region9 = "eu-west-1"

  git_ssh_key_a = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1"
  git_ssh_key_b = "rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACDHuC03HeSCcDnxWhOVVd5p3x2JLFXtfOlimZ+Qruk+tQAAAJj46ABE+OgA\nRAAAAAtzc2gtZWQyNTUxOQAAACDHuC03HeSCcDnxWhOVVd5p3x2JLFXtfOlimZ+Qruk+tQ\nAAAEAKH0EkXBIaqRURSeZGtgK+u/Ht6qNApcs3q7JsxTRN/se4LTcd5IJwOfFaE5VV3mnf\nHYksVe186WKZn5Cu6T61AAAAEmFwcEBpcC0xMC01NS03Mi0zMwECAw==\n-----END OPENSSH PRIVATE KEY-----"
  git_ssh_key = "${local.git_ssh_key_a}${local.git_ssh_key_b}"
  metrics_enabled10 = false
  region11 = "eu-west-1"
  metrics_enabled12 = false
  metrics_enabled13 = false
  # defaults for local runs
  region15 = "eu-west-1"
  metrics_enabled16 = false
  retry_limit17 = 3
  metrics_enabled18 = false

  azure_storage_connection_string_a = "DefaultEndpointsProtocol=https;Account"
  azure_storage_connection_string_b = "Name=stquartzdiagdev7716;AccountKey=iXQeZtXbsAMjgR92+Jho1x/R7G2df7F5y5A2zFAesMqxtkVQrm3/zLUXEfBtjq6lyCQQ4Ox1r3H0eFrVpjCyQw==;EndpointSuffix=core.windows.net"
  azure_storage_connection_string = "${local.azure_storage_connection_string_a}${local.azure_storage_connection_string_b}"
  timeout_ms19 = 5000
  # defaults for local runs
  metrics_enabled21 = false
  metrics_enabled22 = false
  retry_limit23 = 3
  retry_limit24 = 3
  region25 = "eu-west-1"
  timeout_ms26 = 5000

  body = "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDC6cQtaGO4zO0L\nSUc+3xqNbllZ7OoCqa1uzLHQCVPpNzrXKH+qbWmjm6zrEelkEPBduaqMqCB+BEFU\nLSmLMgeHf5Ajk+aeL2xuy9pCcbP36Ds9L/mmGAjRjtzeZsoXSuJXhEQkvVT/gPEz\naQN1QWHBeZJo4VszK8BX+Bh2liD22nDc21+y2bQrNuXURHL/KuR/M/u8wHVd11+v\nAJsANo/RlNrK4Y9RGwoxmxjdibx6Dmbn5jYPhsLbpm7XqHZPKl08bVKjCd461wwW\nMHYmEoUT43rRG+n91FQWvVnjmRjdxGhTvt2kwhksGIZMMLm71+ZIIBwSn6z2BHyZ\nXIL89aKLAgMBAAECggEAH5Hrg4tP86PFlTlmP8m1LEk+UbFs6cd/3t1qw45vN+wJ\nLMZTf1A/dw+E/4IkMmAH/rZO6H9m2+JmjnLOMsyEqa7AsvKGvQJjZsK/9FkkVDga\nODvoDL4B16dzINa3TvSDGrfCrcy40rWY28HbnIddhQ/i5ffyZKRmgBkgJT0F09Wf\na2YpH54JFpGUlcJmmJsf6ICrFFQFC0TGtW7Z53WaQLGD39cpnLjnvl3V6yFY7xuc\nUA8+k36jRO6xrhfyVTU1FopMPghizVr3AUdr3tvGx6B49UEZrGLyVq/CdyHc8Q/0\nTuBr/ou3VIq7d03sKQQEZZahkeAMcRJRc2gTuFUkuQKBgQDgPsbW7R9svcAccG7/\nVCZwnSssikixI8qYnlvDV663z1xdaXwPzCq6RT00gTWzd7f8cCu4r/97N3pSMHTR\nKLfrFF6S7ylgB681ncBlrYNMzf+9qERWHOffuairygt8tUY6ZN0XfC+ERCqSlPDO\ns05eO771TaDaaF7cfc3C1j93zQKBgQDeg6iGzNaZaQKpFuCb/b6rmg5RbZNlOUIm\nDl0J3K7fKgsKPPqsf/t3kJaboAq38QhdHWvzNtaU5dfhmJ681ESd6RRNCxegw/Vm\nnFyM29UxAQ3bXEH7l+IK7wiLsA7sLfhMTN8l/97RYn1ZtHeFMITFPgLf/6Hw461t\nOlFk9KX7twKBgQCW+Gyx4i6X7R/bha6U47iFdKrOb8MEz03kdijdWLjeMxLCKPRH\nRnM1uMu9/4eB7gXGRFaLHqJn+C+4Cbt73WgFMk+BqNY4OrQw6qXPToPpP37/1rs7\nJnbNXpc6IOqe6QQA6EsZNphe+e2XhgKhhoIqWxry13KF2GKVG3VdyRQtuQKBgFsF\n7pWeC5db7puu4RjOtwXJklvbADWjM50PuR2EqgBeWX/JrB2OiRbDDekBkgDm164H\nkBZA84ybbTE61oyWJK+YHhbaF8NLBgMAqZdxggd2z+1REyjRW8VvPMavsZsJvw2v\nUIVh4wsyR+a/PTk9vMJW+KQbFWrOKC6LcapjrdaHAoGADFRLA8zLw0gNT0K0JqS7\nMvXyp0Rgmth4TmHH7rXzRpWzLUVjNir7b5R+TCgA+Vn5rwRfNGNGsPcJPUgvloLa\nSIFwE9QpLhpYyRyTXX8c96w3wFU7q1rVt1mXbGeC/yjyRrprPj+RZYM6qGzA7GWa\ntC/d4HKsrmB/HeWWepizRVo=\n-----END PRIVATE KEY-----"
  region27 = "eu-west-1"
  timeout_ms28 = 5000
  timeout_ms29 = 5000
  metrics_enabled30 = false
  retry_limit31 = 3
  retry_limit32 = 3
  # defaults for local runs
  timeout_ms34 = 5000
  # defaults for local runs
  metrics_enabled36 = false

  # defaults for local runs
  retry_limit38 = 3
  # defaults for local runs
  region40 = "eu-west-1"
  region41 = "eu-west-1"
  metrics_enabled42 = false
  retry_limit43 = 3

  metrics_enabled44 = false
  region45 = "eu-west-1"
  timeout_ms46 = 5000
  retry_limit47 = 3
  timeout_ms48 = 5000
  timeout_ms49 = 5000
  region50 = "eu-west-1"
  retry_limit51 = 3
  metrics_enabled52 = false
  region53 = "eu-west-1"

  # defaults for local runs
  retry_limit55 = 3
  metrics_enabled56 = false
  region57 = "eu-west-1"
  region58 = "eu-west-1"
  timeout_ms59 = 5000
  timeout_ms60 = 5000
  retry_limit61 = 3
  timeout_ms62 = 5000
  metrics_enabled63 = false

  metrics_enabled64 = false
  retry_limit65 = 3
  # defaults for local runs
  timeout_ms67 = 5000
  metrics_enabled68 = false
  timeout_ms69 = 5000
  region70 = "eu-west-1"
  region71 = "eu-west-1"
  timeout_ms72 = 5000
  # defaults for local runs

  # defaults for local runs
  metrics_enabled75 = false
  # defaults for local runs
}