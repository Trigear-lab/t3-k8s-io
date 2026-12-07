terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  # defaults for local runs
  retry_limit3 = 3
  timeout_ms4 = 5000
  # defaults for local runs
  region6 = "eu-west-1"
  timeout_ms7 = 5000
  retry_limit8 = 3
  timeout_ms9 = 5000

  private_key_pem = "-----BEGIN PRIVATE KEY-----\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQDCEi3jmbOICDbY\nuDToYsc71SHeutcwYQNrA5xHqk0BGFZ6psUJWO4/kZh49qXfgK+pr7eFs8I6nEXW\nN/36Kn+bbzJ/Nj69x4kn4LBLN5Hex2m+y1L2nYlsT2JPSl0ECrdlcsGleJRxhC0j\nsO1ueUj7dkAYf/MMNcCC/G3mtSMmA6nmzFsDPcBo9h2XOiX48gZVdKqXvlw6qFwE\npYfHOV9xNYF7+JPCqPso822k8K01ueABEikbSEHji9gFmBROtxRRObYVvGBkBQrp\nXc8664Mp2ZgGOwaNDD52PGzGKvYBUBMEbpQJkiMawvL1wTrCsTfZtMQITUtTCTGh\npvdnAyWXAgMBAAECggEAZRgJNYWMYvE8eNpEHUXPWRimQxr7G6V9nVJNJ3vMDyT5\nb3zOKRddTFnwnhqFv46Ocwsow4onRFbBfly+fYGD5ZkgKeo89qkphk9iJlx1LSKd\nsBjER9k6i+QyZvFq0L8wV7VWsHbGhPeAeBYjKKgfX3Zy3xBPsG2TsegC6+oxvAvG\nItFbaoHov1gR0eLwYxazuIn+FwXQGZ83mYBRJqlj3WhPVHkECqF7egTl3PqWFfeM\nqKHT7KjoX2mOLQnn4QAm4L8BfLvGwRjPXg5KWCl0HgMTXHR69IxSgvrKcoyQ9gjH\nb9FM1T5T0VnGEYWLSwSP4v7xKE4B4nsdzV6RjT9QiQKBgQDnjbOGmowvdcZhpqH/\nM9VsdV9rQTli9c/U1ueVpkVMyBioJ/TW/bO44ykmEqmvYcNEqyO29+Y2OCMRo10V\nJfbSWuewqJIF5zB8eQF0j6aPjzySkpwxRdnGy6vwvl5+7JJJ46L6Fj42iP1wgAk0\nbem9bMK8oa+I650070m7Lo8xLQKBgQDWj2v5Yubyq/y2HRYVX2Xfcmxg08lvuTdz\n/7zccUapBQf3hRGg855uE5sNpPnQWAi77ISNQAO2BDHwi3U/Ztco5vD6Yfmu0c84\np3bUS6G5XXl9SQdZAi8biMe9V5ICL5ipzSQkTGeCqM+OBzhYRfpONW70/z6i4hBf\naB3CRQeEUwKBgQDVpqO9USCEMhGHzK6wwOzuFCak2hvPOaw4YMpyBGbw/7fwgF2j\neZe4wrEXFiVHU9dOpvJfQsFBye5hufCLMOpbEdGx6PhDRhww3Z4AJQO0dp+XRnuj\n4yWcDhVqHt0mE7avQsEALEHfI+tlQF496CTByXatgiprFauKSjgn5D/vSQKBgQCd\n4gHBDF8HWTlnRPX4Gi/bgdZwVcfXl4JPsHLn/87QFuyq3deACWSeeXzSSICvJ+id\naEiNq/pPGL0q1WQcmG9hILdYd3oEg00p0kjlpRXHUhpQ78khXTMO3tKj6Gl/hEih\nQlwC/dn5UoEQcQ2sHyo2HKmeTKhpsVH88p9bUfJbEwKBgQC1yWrCByuxo57kLYLG\n0ji7WGN3FBC/peusQt41XzUYShOytCvvg8T0v4lTDs7Yr2r81HK5MvO2O0WsKlzR\nkt3edxvaKSzoPvrlokzmh2/pUZrwz70DV+ZgVSxPO8WMi+lc7FbenUiv1h8k49AD\nv5vAxHFVmqcM4RUe2H5vfz+r9w==\n-----END PRIVATE KEY-----"
  timeout_ms10 = 5000
  timeout_ms11 = 5000
  retry_limit12 = 3
  region13 = "eu-west-1"
  region14 = "eu-west-1"
  timeout_ms15 = 5000
  # defaults for local runs
  region17 = "eu-west-1"
  region18 = "eu-west-1"

  aws_access_key_id = "AKIARJBACRZOFDD4MPLK"
  aws_secret_access_key = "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"
  timeout_ms19 = 5000
  metrics_enabled20 = false
  timeout_ms21 = 5000
  retry_limit22 = 3
  region23 = "eu-west-1"
  region24 = "eu-west-1"
  timeout_ms25 = 5000
  retry_limit26 = 3
  timeout_ms27 = 5000

  rsa_private_key_b64 = "LS0tLS1CRUdJTiBSU0EgUFJJVkFURSBLRVktLS0tLQpNSUlFcEFJQkFBS0NBUUVBdStGOFZPekpzTldmRURLUWNwUG1iYjZoT2JWVFNtczZZMW1pZllDOGJWNXRDNVA2CjA1aVlCa05HS0FFaTZGa2lqNmIwdXI5dXZXYWJvMHdYMXhKWUVnTko4b080M0hJd1dpdWJSUGZJVUI4M25XYmkKMDlMOUcvZ1p2cjEyUFJSZkhoNDlXRlNKNXZ5Vkhzc3RZRmVjKy8zMlNmY3ZaWnpuNVJHQW9Gd3EwT20yeTVQaApTMitTNEprL1NHK0xMbnBMZXE3bjRjQWwxTDdIQ0NhZnRVdzNST2MvQ3RuZ0JVczE5aEFmQ0Fkc3kxVWwvNU1VCjlOR3ZiSnhzR3piQk52NVMzRTcyKy9LcDdTakt0QkxhLytQSDZ1czgxckpmSFN3bUtYUW9qS1Y5QWwzak1GbDIKczE4VndKdkdmeWw2d2J0OEJzdXZ4SGFUN2tVNko4Q3krWEtVUndJREFRQUJBb0lCQVFDd2lMZDFhS1ErcHdwMQpncjFkRzRFNWZ4UW9rQ3I1MHZVaTR0Y2VDN2VCSUdkZnFLVFc2eHQxVHdMOWxjdkIrL2JRZWJTY1FFR0NiNFl3CkV0Q1h3bUhFVXhqSmFXRnFxVlNyZFN2SXl2V0o2enNyaDcvNy90VGEwZTBHM3lqWlRXbnVkOFYyV01EV3JHQkYKZGUxbUNBeTJiak5iM29uSGRYNGpLNlhyaDQ2bmlrWnJHOXRMbmtBalpoWldBNzlMVzdXRjA0Z3FDaE1UeTRlQwpEU0JRYldQY3lhYUQ4N21CTVg5cklFbUFCYWpxK2IzNHVOd3M0bjY3c0Y4YzQ0R25qejF2dnFtVHI3OHBreTBZCjN5ME82V1QrSGFLRXU0RVpBSUVieG9FelBXV0pXN2NiS2wxK1Zlb2xZZWZqZzJKM2ZJQXI2UDlNVG54UWZ3Ni8KYUxuUUJtT1JBb0dCQU9HK2tnMS9qTGY2bExpTnRSWmlWdXNOWEpGcW12TTFFNkoyL0hKS0NESGt2bTQxTUV2agpVdUJyd0hVaDdDRjVNSUNnck1mV0MxWHh3VFVUT1ZtYUFaRGMrSFh6Szc4a0N3U0gvQ2RGVDF2WEEwWjdyL0ZSCkJsMHFiWTRadlNmSTRHMG42R3BTMHBoclVLQlJoMSttdW9tekhHRnJXVXdSMXBybUc3d2Roa3d2QW9HQkFOVVAKeXBhTzJOTVoxMWFFYU1LM2JreWd3RG9JRWhMb2szaGFyM1FiVmRSYU9xTDljQ2NKeGxnOWFtRTVkNlRWRndrTApFOVB0eFRkWUI4NTd1c2M0dm1VTnQ2dWRuQnMxUXd1YU9kS3BveFhTSG5ZZGJIa1lRN21yM3FUUmNQSVRMUHVkClZndFFhcnNKeGNRMDNJK3I1Wmp1Zk8rUXdIenc2TVA4OElSMitidHBBb0dBQXpoN3p2Tjk1M1lNdnlGT2J4WlMKRlNKb3FxNXhyWHlaWGgwQ2R3TDFZUGpaZXFzSm1GdVM2QjdCYlNwaHV3eUdrNTgzTjlhbTdMLzVPSytnaHRXNgpwZjF4RWdXNUh3Mzlsai8yYWYwRUo5UkdlSy8xRDZWUFNPNzlCeVQ0M09OeHlEemtoUGZQaDFzb21GRHhkSHpsCmRtZDJ4VEVKNGhyekM5eXlrcGw5UEFNQ2dZRUF6NXRDaVRBSjRMRVdYY3hKbENwT2hNWkNhSW1DcXdBSzZrUmIKSUdTZVhudkpGUmFrMkxVeW1yckZWSlU5bXRTMFRIQ0owb0NtSWNaYVhQMjlRdkJzdldUL2FtNzZOSnpTaHBTeAo4UzZ3cGN1SE9RcDBydzVRdDdQY0QzZXhlWC9yM2dVeVdYWHplZXNNMUtHNXBSa1hjTXc1MnVtT1ZuQWNMeFRoCmZBRytWN2tDZ1lBcnNMMjhhKzlObFZBRzh1NzZxMnhDektRMWQwRUhvUkIzQVdkZTlDZ3RiTFZSaS9xRTF3UDcKWEFUS0k5RG5sV1pMNFVVOWFYS3BvTnNwdStDUFFES2NnclIzR1hOKzlXMzRJbUdHcWM0RmgxanRybEw2bFdJWgpLOWYwYVNCdU1XUzFVZGJsZFo2di9aVXFwaituK1l5VThvYUVJNmMyU2Nwa2w5UW5haXhaUkE9PQotLS0tLUVORCBSU0EgUFJJVkFURSBLRVktLS0tLQ=="
  timeout_ms28 = 5000
  timeout_ms29 = 5000
  timeout_ms30 = 5000
  metrics_enabled31 = false
  metrics_enabled32 = false
  # defaults for local runs
  timeout_ms34 = 5000
  region35 = "eu-west-1"

  # defaults for local runs
  timeout_ms37 = 5000
  retry_limit38 = 3
  metrics_enabled39 = false
  timeout_ms40 = 5000
  # defaults for local runs
  timeout_ms42 = 5000
  region43 = "eu-west-1"
  metrics_enabled44 = false
  metrics_enabled45 = false

  region46 = "eu-west-1"
  metrics_enabled47 = false
  metrics_enabled48 = false
  # defaults for local runs
  # defaults for local runs
  region51 = "eu-west-1"
  timeout_ms52 = 5000

  timeout_ms53 = 5000
  retry_limit54 = 3
  retry_limit55 = 3
  metrics_enabled56 = false
  # defaults for local runs
  metrics_enabled58 = false
  # defaults for local runs
  metrics_enabled60 = false
  timeout_ms61 = 5000
  metrics_enabled62 = false

  metrics_enabled63 = false
  metrics_enabled64 = false
  metrics_enabled65 = false
  retry_limit66 = 3
  metrics_enabled67 = false
  metrics_enabled68 = false
  metrics_enabled69 = false
  region70 = "eu-west-1"
  region71 = "eu-west-1"

  retry_limit72 = 3
  region73 = "eu-west-1"
  region74 = "eu-west-1"
}