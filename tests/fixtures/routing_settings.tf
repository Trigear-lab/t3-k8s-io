terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  # defaults for local runs
  region3 = "eu-west-1"
  metrics_enabled4 = false
  timeout_ms5 = 5000
  timeout_ms6 = 5000
  timeout_ms7 = 5000
  timeout_ms8 = 5000
  retry_limit9 = 3

  prop_a = "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCpIPDehf50Mwzw\ng9sS1pW+1OXUgeF85WXXUOXIvHYAUtinSlKPm5OHntKkkIl4okcNNIjJKRiRsXAx\nHaSMZKI0qqRJo5IiVHogO1gs4iJRxmxC58QILPvwNdY2QVgcu/022xTo8TkGZxcu\n86qTwhbejxH7hHMGq43OTjWEFUgNGa156Tg83l+M3F/chcfKTr5rr+P7wXpbs69+\nzLm4Pf2tZhY6L2tXKlvpRBJdxTqvzY8hilDz9bSYceUh7qxNWVQm+PrwcNoMHxj1\nW0azhz3ISFmCErLzZ7NEEglhmzeDrVlLm16+w4oFkgpzN0JKp/4Bky/AxZFJhxYc\n0wDpDUYTAgMBAAECggEAW3DE6fqWJWsIfu07P8cm9SMUE74ZFLbORgimA87pGamx\nG1mSo7Qgon2bM4A14zQRqDEUF3aRowvFNbjqI0GxdTohUvMN6mO0F8MeHD4zAfV+\nyPmXwjfYCvqAk5rmsbpt3/+5IWxyQWTxYuA5BGQ2iyPdPBhTPHL6W2Vrh7sd1n5/\njNI+vG6oFENzm5e6Yi5Vn+3aZerZcwws1FT5ZU39hD5ePPwltZB2wsWR7yrcR+2U\nGfrDGnW8xFH9khZq2X13mHBhEpxJAA44+TTRAnm3zs1EggDU/rsNilHF3YINYA38\nWKp1+dKhWLYGIvPjWCxprrYLRQ0hZv5ypVfP75u+6QKBgQDQMy68QDJnT4Qk0I4z\nhIPQXg/khnyfXiRGjMQmUCfK5G11pU+suc23doSuoMTXSinHZRMINg+3j+wpY/qg\nWumIHjoqaqtvx+YZP3D1X8+o20IqYqaY+LGcTjVAinyJpIjn1ftdaW+oPNF+bAbE\nPWjxkVh5j0oFkBpXFRADYz1GLQKBgQDP9V7L2J+2agMsPEGE3qqdQy/dceSlXjQF\n5US9Us58O1IRbpYh26k1pTnCicOUiteAynRQabyUsrMT4McFgqLiOPbtOicZPnSg\nM5Y33x+j1ZYFvmdgXDuRXK2CulJsvt+SkQXzgLdPU2GC/0N2fKCMuQ7vpvpyrLee\n2Epu/nalPw"
  prop_b = "KBgQCWAOphM5edG4tHwwNRVt5pl/u3WLYdVISqV+1S9VlWMzIyGwLG\nna/7yOZbsvVfb82eHdKSjfDQ/l7Wi3QdaKLtMWoS+Xu/M7Uy56SJBZjmPeL0CtOh\nTz0YMrjnYV/NA8Cn2GIcsUSDYB5ICajuZphfw6qNGpHoZCS2LTS2XB/fmQKBgFXO\nF2QiqJuamF6LKjmJqnoi+7/yO3ZkLTD1jWxUm3A1BcK9j2K/AM1qtC9pqnJC63Jv\nlpiLWE0+gpdEGrpSUaTn/jKZ2QIYfASR5Hx/Ks3t1e3ex0bCJ63twIX9HP9TrmoK\nPptfU8N+UvC7JHniKFiIDvqhOhtQ2p7G/cdYZVn/AoGALhIcnjKEus+zF5SjPC//\nOKfITKATK53fnrpFDG8NOVI4yRhwpijp6VEZ66hc00tqUFhH26HWtdGaUQsktGjk\nlzhJ6dfbXNgkST+tiR9eQ3CU50vOFbXb7mKk0+Cb4pPsw/Rkzx0iDW4LSm+BUsxz\nHbFpq3FFaRUy+u6cXL7vlc8=\n-----END PRIVATE KEY-----"
  prop = "${local.prop_a}${local.prop_b}"
  retry_limit10 = 3
  region11 = "eu-west-1"
  metrics_enabled12 = false
  metrics_enabled13 = false
  region14 = "eu-west-1"
  timeout_ms15 = 5000
  # defaults for local runs
  retry_limit17 = 3

  val_a = "ZdQ6Q~B-5XwGEMf0SJ28JLta98"
  val_b = "1Of4Ly"
  val_c = "qYX~zcAM"
  val = "${local.val_a}${local.val_b}${local.val_c}"
  # defaults for local runs
  metrics_enabled19 = false
  region20 = "eu-west-1"
  # defaults for local runs
  retry_limit22 = 3
  # defaults for local runs
  retry_limit24 = 3

  pwd_a = "Spruc"
  pwd_b = "e155!"
  pwd = "${local.pwd_a}${local.pwd_b}"
  # defaults for local runs
  region26 = "eu-west-1"
  timeout_ms27 = 5000
  region28 = "eu-west-1"
  # defaults for local runs
  retry_limit30 = 3
  metrics_enabled31 = false
  metrics_enabled32 = false
  metrics_enabled33 = false

  anthropic_api_key = "sk-ant-api03-G0wwyiuTHFe4eUs04hEPJytyXMyt4fMPegS9rWDFwOu04J7baHtjYQXjWuIzhqHNxOAcdC5SV0KVCowN6uT6-aX-DB8RgAA"
  # defaults for local runs
  metrics_enabled35 = false
  metrics_enabled36 = false
  metrics_enabled37 = false
  region38 = "eu-west-1"
  metrics_enabled39 = false
  metrics_enabled40 = false
  retry_limit41 = 3
  # defaults for local runs

  setting_a = "mongodb+srv://dbUser:UIkVElvpoRMsHMC6@cluster0.fmeki.mongodb.net/?retryWrit"
  setting_b = "es=true&w"
  setting_c = "=majority"
  setting = "${local.setting_a}${local.setting_b}${local.setting_c}"
  region43 = "eu-west-1"
  timeout_ms44 = 5000
  metrics_enabled45 = false
  retry_limit46 = 3
  region47 = "eu-west-1"
  retry_limit48 = 3
  region49 = "eu-west-1"
  retry_limit50 = 3
  # defaults for local runs
  metrics_enabled52 = false

  azure_storage_sas_token = "sv=2024-02-04&ss=bfqt&srt=co&sp=rwdlacuptfi&se=2024-11-01T01%3A46%3A07Z&st=2024-10-31T17%3A46%3A01Z&spr=https&sig=RlUwYkOVF%2FMyCaGx9KVt5VNjU3VK6YJs6W826h2IjoA%3D"
  # defaults for local runs
  # defaults for local runs
  timeout_ms55 = 5000
  metrics_enabled56 = false
  retry_limit57 = 3
  # defaults for local runs
  timeout_ms59 = 5000

  deploy_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACAu9HBVt1tbjP8euy9Wt1SyId5RfB3Xu/aWcfxYotqOdQAAAKA62uV8Otrl\nfAAAAAtzc2gtZWQyNTUxOQAAACAu9HBVt1tbjP8euy9Wt1SyId5RfB3Xu/aWcfxYotqOdQ\nAAAEAxnfhUnPK8NxK13ofiLWi+CNvnr9YytW5elWxqQ0o1by70cFW3W1uM/x67L1a3VLIh\n3lF8Hde79pZx/Fii2o51AAAAFnN2Yy1kZXBsb3lAanVtcC0xZGZmZTABAgMEBQYH\n-----END OPENSSH PRIVATE KEY-----"
  timeout_ms60 = 5000
  timeout_ms61 = 5000
  retry_limit62 = 3
  timeout_ms63 = 5000
  region64 = "eu-west-1"
  region65 = "eu-west-1"
  # defaults for local runs
  region67 = "eu-west-1"

  arg0_a = "ghp_v0G94P13bdJVg"
  arg0_b = "UOxjDzRwI5TN8Tre93YpUHy"
  arg0 = "${local.arg0_a}${local.arg0_b}"
  # defaults for local runs
  metrics_enabled69 = false
  region70 = "eu-west-1"
}