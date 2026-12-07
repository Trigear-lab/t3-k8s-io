terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  retry_limit2 = 3
  region3 = "eu-west-1"
  timeout_ms4 = 5000
  retry_limit5 = 3
  retry_limit6 = 3
  region7 = "eu-west-1"
  region8 = "eu-west-1"
  timeout_ms9 = 5000

  extra_a = "DefaultEndpoint"
  extra_b = "sProtocol=https;AccountName=salumenfuncdev5924;AccountKey=Nysorg8220Lj+MGjEWTYynYcAsq5V/BnGWxyUTllP4eb4G3Bx2Sh+W"
  extra_c = "BkDYMJ/a33VZhey/tnfmZIkMBqIMtYKQ==;EndpointSuffix=core.windows.net"
  extra = "${local.extra_a}${local.extra_b}${local.extra_c}"
  # defaults for local runs
  retry_limit11 = 3
  # defaults for local runs
  region13 = "eu-west-1"
  region14 = "eu-west-1"
  metrics_enabled15 = false
  # defaults for local runs
  region17 = "eu-west-1"
  # defaults for local runs

  meta = "-----BEGIN%20PRIVATE%20KEY-----%0AMIIEugIBADANBgkqhkiG9w0BAQEFAASCBKQwggSgAgEAAoIBAQDac69a%2BORSfGGO%0AxuwI7zCYC0kFr%2BHjPhcKncgq8cR2tfZFLwBrg596%2F1GUOA3eq2%2FYKJo4OYBMVae9%0AL6h9U%2FS%2BZxyAtV5uOK2SJVXN1KR4LsHwiiDj5AyZbhW4oqiqqs7gqw5R0sglBGyF%0AWek8x5K0R8c059dqMCZyFp9G4WS6fO3A1uLOlhgRzuENbCO5CD7whmYPmIPcDpZg%0A1FiH7UtUVRfYGXUAOrLAv3T4%2Ff7DwO87nojufePW6fqGlvlfRJN4eS9wOB20DsdT%0AMGgWEreCWqUyC1e9E%2FXiUB0xEhz1smeLrM8qkNSsd54IDSDIhKLSjoK%2F3tosQWhG%0AQOZ9CoVHAgMBAAECggEAZOQhDOb%2BrIn9lK%2BSu92cl9w%2BcX312boHckPE%2BvCGSD1p%0A7DH1A7LaqTfaOZZZ8YlEMpUuBOGpu5ejzOCB9MAdvQJqS5d4cXeD0oejxVh8TXVq%0A5Okmn5nnp8UMCyY0t%2F4DZggaqPessEwGwt%2FvtL6HpvOvsWOSPdzXJMIF9fqLRwUp%0ALWi0rYZVH%2FflYqBm16G%2BsRK3pAds6ffPqPl%2Fl5TRHg17XzYQZ5abinKOrQLjBhFK%0AUTxnhnsfCNWVvaT%2B%2FqhJKRm46H74V6EHB0YnJSZOsb9UDeRZ0y70F2OhS8xZgZks%0A3%2BVwY9nRaXC3fmeNmRiQXrLkfUxGwXRO4tq3GIo0QQKBgQD3pFNGEZI92vVgpNGq%0A7t84d0rMBnvrAN7wQnnG9NEAl%2B9Jm85RhC4EJxy58QunAR3q6yvTCjLGEuSVR8Ng%0AfpWQGAWFOZJvtB0iMX4z8GEggDVZYqS4g9wEfGlH%2Buc1XyjQ8c4Ech7PQlgWEXvH%0ANPybRngFgUlnvCd1JZ2148kFSQKBgQDh0yb%2FtZSgi%2B0cuIf81QyFFF7QWFogvnUX%0AJEOxq9Zsvum8IUi9ZvKBDfaN%2BL5GxN3yiBPGI9%2BfPNxNgKOEjFCgPWmIS8JCh7r8%0APoKd4BdA8Qs7HwCFprB9RRZ%2Bvn44OZSp%2Bir6JAshTDLOk3wJSiIm0DrdUr2apgCS%0A0UGSEoeGDwJ%2FciVMPP%2FcaKaEdAeEnUV9nold8K0McUX1fMknWI1%2FyMY%2Fha5La0eB%0A7mgY1ZxFwrTBFYdQq%2FYHcUVEF4r8g33VcpWf9ciTtulOhHRLt6UVH%2BX4sTrGskYV%0AI%2Fw0ivkbmX5DUgwi6emwSdhKweFNLIU%2F6lKQ%2F%2FiX3Tjc9yJfj3dvMQKBgGZ1rmEg%0A2uGI%2BzknxJODep2641X2cFYg8%2FFfA9POGojWiihQlbdRyT%2BivTYnIPXtBqKu%2BQHS%0AbvjJ3U7QyeAu5bn%2Bgy5S6T3UZZNjLVJCRWqysxzM8Siyu6rquM0i0xPhlEEW%2F37k%0A8aPW9cpigkmYuCwSGFMo4lwTa3kxtmV3QMQjAoGAVsHy5xj8mbC0vx1dKfo8zmip%0AcQlt%2BD%2Bs%2BgG9BHWCCzjFJ3jwWC%2BYbgExNtwLcLt%2Fb3IcvjNIgXlEjZsh3Z571Z11%0AYKUSMxxS2yCI3A9y3J%2BkCAUq%2FVNMNjfVgYKkCZb6edwm1rFu9r8l6%2Fzk%2FW2E9Z13%0Ab%2BfuC9NFtEFxpKpUdPY%3D%0A-----END%20PRIVATE%20KEY-----"
  # defaults for local runs
  timeout_ms20 = 5000
  timeout_ms21 = 5000
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  metrics_enabled24 = false
  # defaults for local runs

  timeout_ms26 = 5000
  # defaults for local runs
  retry_limit28 = 3
  # defaults for local runs
  retry_limit30 = 3
  timeout_ms31 = 5000
  retry_limit32 = 3
  metrics_enabled33 = false
  metrics_enabled34 = false

  google_api_key = "AIzafufWDUjv_r9UfxwPC7HhbTAacObGmGjhbVA"
  retry_limit35 = 3
  region36 = "eu-west-1"
  region37 = "eu-west-1"
  # defaults for local runs
  region39 = "eu-west-1"
  retry_limit40 = 3
  # defaults for local runs
  metrics_enabled42 = false

  payload_b64 = "RGVmYXVsdEVuZHBvaW50c1Byb3RvY29sPWh0dHBzO0FjY291bnROYW1lPW9yYml0ZGlhZ3N0ZzQ0NDU0O0FjY291bnRLZXk9VXYyQVJlVExTWUtzWXdmUUczN2hWMTNtd3lNWGI0UkNGdW5sb1pQTHRGNXZJelA2aGVyWkpFRjQxOEQxdm1UQ1VEOGJ3dEh3ZzJRL3ZPQTVkZGwvZFE9PTtFbmRwb2ludFN1ZmZpeD1jb3JlLndpbmRvd3MubmV0"
  # defaults for local runs
  region44 = "eu-west-1"
  region45 = "eu-west-1"
  region46 = "eu-west-1"
  region47 = "eu-west-1"
  timeout_ms48 = 5000
  retry_limit49 = 3
  # defaults for local runs

  github_token = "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"
  region51 = "eu-west-1"
  retry_limit52 = 3
  timeout_ms53 = 5000
  retry_limit54 = 3
  timeout_ms55 = 5000
  region56 = "eu-west-1"
  region57 = "eu-west-1"
  metrics_enabled58 = false
  region59 = "eu-west-1"

  retry_limit60 = 3
  region61 = "eu-west-1"
  region62 = "eu-west-1"
  region63 = "eu-west-1"
  timeout_ms64 = 5000
  # defaults for local runs
  timeout_ms66 = 5000
  retry_limit67 = 3
  timeout_ms68 = 5000

  seed_str_1 = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJiaWxsaW5nLWF1dGgiLCJzdWIiOiI2M2ZkNGM0MS1jMjA5LTQxYTEtYTIxNS1hZDNhNGVmOTBkODIiLCJpYXQiOjE2OTcyNzY2NDQsImV4cCI6MTY5NzMwNTQ0NH0.8YpSk4bCje6Qv3VZQtHT6hnL7QkDtGc2A5nW0tBd-oU"
  seed_str_2 = "QTKq2pceX3*7#hY2qZks3r8E1aIZVW-SdKc4K9OvD&r@"
  region69 = "eu-west-1"
  region70 = "eu-west-1"
  region71 = "eu-west-1"
}