terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  region2 = "eu-west-1"
  retry_limit3 = 3
  # defaults for local runs
  retry_limit5 = 3
  metrics_enabled6 = false
  region7 = "eu-west-1"
  # defaults for local runs

  # defaults for local runs
  timeout_ms10 = 5000
  timeout_ms11 = 5000
  # defaults for local runs
  retry_limit13 = 3
  retry_limit14 = 3
  timeout_ms15 = 5000
  # defaults for local runs
  retry_limit17 = 3

  retry_limit18 = 3
  timeout_ms19 = 5000
  retry_limit20 = 3
  timeout_ms21 = 5000
  region22 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  azure_sas = "sv=2024-08-04&ss=b&srt=c&sp=rwdlacup&se=2026-08-21T14%3A44%3A31Z&st=2025-08-21T14%3A44%3A11Z&spr=https&sig=EUvoON%2FcckC%2FhxwPK5g%2B%2BuBdb%2B37aP9rZG6al8O0I0Y%3D"
  metrics_enabled26 = false
  region27 = "eu-west-1"
  region28 = "eu-west-1"
  retry_limit29 = 3
  region30 = "eu-west-1"
  metrics_enabled31 = false
  metrics_enabled32 = false

  aws_access_key_id = "AKIAGXQEYDSS3Q5YPN66"
  aws_secret_access_key = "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"
  timeout_ms33 = 5000
  region34 = "eu-west-1"
  metrics_enabled35 = false
  region36 = "eu-west-1"
  timeout_ms37 = 5000
  region38 = "eu-west-1"
  retry_limit39 = 3

  value = "AIzakOpYsaLcVMSYK-0QIQ5rK2UtKdmhxn9JkXA"
  metrics_enabled40 = false
  metrics_enabled41 = false
  region42 = "eu-west-1"
  retry_limit43 = 3
  timeout_ms44 = 5000
  region45 = "eu-west-1"
  region46 = "eu-west-1"

  buf = "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQC7XPTVOWggC2+l\nAPUj50jidM+2Zko4NQXpdd5RPtVoeaod/DDQ7dxNim583T0NmyytvvfhyoNd33up\n3mW7ph+gAxQC8audrOP+cEDbGfezyLLy/IZwphq46OQMwXoXgTB08t7b6Be7oa2S\nqB3OdVRLmxHt/BD3A4OPv97P+oXNNM7jcGeYfoT+pk+bAJwNYm8QDO9i1vEp7UXs\njjuJGyJ1ES0cXC2u9mcC1F1mEuV2kDq/3MQFrZ9yb5FNn15puvIPi8fkNyMuUdgX\n40v05ywTCPter7FHFwrWTV02LtiXPtbiv68+jBiBs8YmwrtZGdswSW590/FlsZC2\nFm34jBWJAgMBAAECggEBAKTXPMSX1CdVSG14cTScWMB8Gv8T8bqP09q5i9YZHPLl\nD6l/5ob6rnc+EsUidIOTAXT/beEmJfuiEo+6DfFRT8Oc0a9hZia8JH8Hzde2efqf\n2ej0CWf0i9AhffpHAp7JV5Oc1jvNb4vxy98ar9aj3X0DOnwR5+8bFVWUbni2pZ+K\nkqxVSzBOv2NXL4uJfqyShsdOPSd6fKZlk5YjG1TQoMk8RbXfnp4bOU0E/BD8YEFT\n0JBHcq2fIZpvGaaelg2W3wcaccPrhMZgt8a9RXvCIJQDeetgwe3Am+gLTUff8JiI\ng5IIGVvbyuB3bnoQIfhMHmuP4C+GMYgtcia8LyqVFu0CgYEA7qNlt9c/drpXg9ih\nlcrKvy8QBLslZyAl+0ok1NnnbocY0M/GpjgwBmW+8YwoD2hjmzJQI0mKVjAPj1Wm\nHZBPtJbq6mA4t/0L/TCJXe9akiA1Gtxkhox95s0F+a6FMNQE/2px9QNrGncz9U7w\nzZiYJvPmhh3tWWCGO7bPV7G/wHMCgYEAyP6RFZcRTKxyjQm/LajTH1NQsgelTWKi\nFLIE8kVIskq3A66/reoo3skXNc8XRQJ71yK1JYTChaXzLTN/j8fvV5Gr9zLjk5Lk\nBFAGrSDFnxgArib9E58U73uUIYaQqTroRXz3jB5PD9gGcU2bl9aLwLaiFqwNW7qs\nHl9QywaZvxMCgYEA3K0FFyhZa7WN0EK3ygkpy/n9WiKlx+OWu/YocRzAQxly/UXm\ncTdsUb4tALmXIghqc83nBXqwDluLSATwBE67JkiZG/u2941tVMlZfiAlJRPbh+de\nnn20v4XAjM+yIyEtLfSFRQnQNT0eMy64x6bgrMTG3Cc4oXn9J6M5weKBa7kCgYAQ\nfyxjTEHkPCcuwkUJt1iUsp7l7dC4eEb7Ud0sEVm1IILC753V5WkzV+fqx7OOO3T0\npGmfybS5iXRbGmX25B8V3ePyZx/cperHG9ZgcVcnBq5PnO2apazvNwJiegv3h9k2\nktoyiu5MS5vDwu3pWXeg+px1Jev2wmyMFaCo+UK3NwKBgFBedoBuChZIEAQCe5FE\n0Leli2B8gHyt283+488Vv1d1TNycH21teKP0OoKIX5lzS9dtN2Lz1RQlCltk8OJ5\neMVx0jugVo51ZGaMWLvS/XaSafVBbUpaf0VtYF/LLnzphSQ+ehe9wwy4xU2A3i5K\naO7dX+N5Ql+H5KX8phslq2bE\n-----END PRIVATE KEY-----"
  # defaults for local runs
  retry_limit48 = 3
  retry_limit49 = 3
  metrics_enabled50 = false
  # defaults for local runs
  metrics_enabled52 = false
  region53 = "eu-west-1"
  metrics_enabled54 = false
  region55 = "eu-west-1"

  slack_webhook_url = "https://hooks.slack.com/services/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"
  timeout_ms56 = 5000
  metrics_enabled57 = false
  retry_limit58 = 3
  metrics_enabled59 = false
  # defaults for local runs
  timeout_ms61 = 5000
  # defaults for local runs
  region63 = "eu-west-1"
  timeout_ms64 = 5000
  retry_limit65 = 3

  azure_client_secret = "isu5Q~DGlXGNJh62l8zcINRM93bcJWA.x4QOW9y4"
  timeout_ms66 = 5000
  region67 = "eu-west-1"
  retry_limit68 = 3
}