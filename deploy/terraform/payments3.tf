terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  retry_limit2 = 3
  # defaults for local runs
  region4 = "eu-west-1"
  timeout_ms5 = 5000
  retry_limit6 = 3
  region7 = "eu-west-1"
  region8 = "eu-west-1"

  # defaults for local runs
  retry_limit10 = 3
  retry_limit11 = 3
  timeout_ms12 = 5000
  retry_limit13 = 3
  metrics_enabled14 = false
  region15 = "eu-west-1"
  # defaults for local runs

  retry_limit17 = 3
  timeout_ms18 = 5000
  # defaults for local runs
  timeout_ms20 = 5000
  # defaults for local runs
  region22 = "eu-west-1"
  retry_limit23 = 3
  retry_limit24 = 3
  region25 = "eu-west-1"
  retry_limit26 = 3

  private_key_a = "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQCpcxzNGEuzzVUQ\ny5Pkd6m9yR84SdZdA5vfS/+Q9BHN9OQ7SQBz5PuzperWOfs3sP+5UC5vsxqIb1Ir\npWXbFSfQpr9xGhagxSbPa4yVLcj5i/I5VRqBD3QFtaNxXwPpmbFrq8iZGVBbR9xK\nP+laIIJAzaenKCUGHbhDE+R4EFXX5xf6Nqxo6W10az6q1hbdJ6eMlX0Lop85hcCy\nLG2eycpm2tlN9sqAJmCPeqy7jNA0mpAJfTIP342lpOXChUgAYe8mWaeZ7idcXaSp\nO/x3YUET2l5H5M7ykaysFpGXJM6uffThiTqthWG4rc6ki0XbzBl2yP3k/p807Q+m\nTvzyEDRRAgMBAAECggEALlvqA0qkW3rPzRqFSbpbXCsMOZAp76SvHnZiYzwDKv/W\n+UlNsGdzXYEFMLsIOgJY1FBVhAXSOoWKS5qitT+idvlH4x+qFS4bIiBgg+fU1kEt\ncfYQnEKoEW/SWZAPN/fujHChHxHH5FFSuZWmuBuwxx38wkS/bF7xLJjipt6BPeHv\nlc713t18cgeANnGspYkllan3l+x8IT52BMjrt87epst69M7hoZ7TC+dnBI4HAe4b\nB+0+V7CmJ4ji8irh6rnwlWxs9V2Q649u/uwDra6D6I936Qehh93Abwc/ASKO6iKQ\nFAiUPrIcRPd0xREKixDCfJ832O2oTXMdvOR0qXeOaQKBgQDbReNoA3Hs8fczbh7L\n8MhiPSr+tVyIjzCy+yDbDAfh6FiGUtZTjc3u25lXoGedhcSHvo2P+57Z6g6gYrdJ\n6vkCHDtnkXCw5D5kh9ynJUH2xAoRP13GPM9/px0YizIkh3K+bO0ijLyZrl7GSZ2W\n4HdDXOlpBc8KvWyK7M3cxyRGrwKBgQDF1N7oeozJIhRLOxcGDwqdw3jPdvf9DhFx\n12KaPon2HrQZlI7L+k5Tc7WobnvewkuGR3LI32kyLIJVF+A1r8+8TexNFgSVUlaN\n97IMy08ZGGV31LSvrl90ijDBfIxoH1AOlWHO+q+q11dRR0jz09leZ7+XuavHXY2q\nY6KgqyH0/wKBgQDG6s7SpBVsy1DjMinz/tn57N2dNW/dXnDiXVk//dkEwl/Ucz+F\ni"
  private_key_b = "uXfow2n5Zc52okgT+hiTvSbYW6lZwg5oVUF6hCl8tXVUymaz3mHlBAUSWGMpfxv\nAumGN1b41gXGB647O9uf9SZ/ECVgIpY4sibfUGFaae+aIZ9fJFXYzDuHdwKBgDAR\njSgHvvWQJkYxUWLTfMzglhYy3gbKyEpU/0xjLbpzs2cTxa6iXy2/y7/lOIvjwd4a\ntjVAs5rRXcm3R29EDMHAXU5Nr0do/kb4jHa3X7zFRMJdGJonUGJMwZQB40vZb+Zb\nPazBFLX6JOlG3N8B9qsNomwHXUnP3YAtPXK0okeZAoGBAJISJEjwxvS6WxUJ5QoH\np9vH+qodQ6ROPXKZh8igy910Qvx/Ph+DV5e7JRP/vDpSEvqcxhB137CFRiSGCQFw\nCyDGD2VLMUSnXeWoJacEXf3YZaflQf"
  private_key_c = "7URiOcyuYs/peIemvWBYwyZ2yE3B4RLhNK\nfm94tDhVI04k2GdIgr4eYsfN\n-----END PRIVATE KEY-----"
  private_key = "${local.private_key_a}${local.private_key_b}${local.private_key_c}"
  timeout_ms27 = 5000
  metrics_enabled28 = false
  metrics_enabled29 = false
  region30 = "eu-west-1"
  metrics_enabled31 = false
  metrics_enabled32 = false
  retry_limit33 = 3
  retry_limit34 = 3
  region35 = "eu-west-1"

  azure_storage_sas_token = "sv=2021-08-06&ss=bfqt&srt=co&sp=r&se=2021-09-09T07%3A53%3A07Z&st=2021-09-02T07%3A53%3A00Z&spr=https,http&sig=Z8CP8GbJhV4kKvLSjypDdu7h9cPy9FS1oKDQO3Akalw%3D"
  metrics_enabled36 = false
  timeout_ms37 = 5000
  metrics_enabled38 = false
  retry_limit39 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms42 = 5000
  timeout_ms43 = 5000
  region44 = "eu-west-1"

  rsa_private_key = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpAIBAAKCAQEAxMCCsCHPr5dj2nTyVgNTMpeZMnfYe7KfLAXqHxvMOo9IJPEB\ncnr2IBJVOQYUT7RX7xSoWipR/8KBUcSDKuthVMbKd6m7rYz19SKUWqwbCuynwcJf\nPa//OkiaD4o697F3tJY049OpRykvtbNZf0zUQbkNdAEU2sIx97CTUSkuj7Q+JR/R\nZnM9TDKzSt1nZvnJFOgxKMhJPU19lgwm+Z8TjF9ZzEsF6Lpu7Iym0EQDdP1RaPug\nrVMCGPfiwzwiAYqJZbVDBmvRlg3SyhIDiEPwCg3v1irArC/UJGWO8kLc0E0Do6R+\nnAo4Wlp41j8vlRz0+hRW2EHalwOnCfTjRfluQQIDAQABAoIBAQDEEIMrOcZY2Kgs\n3jVP+WhDFkcXv83/FnT/zbUM4wqVoIroJTKn/liehSZf+Orssm6eVRufHmUwVYfB\nD+8WKhGIBcFllcLso3fGnHryEGeybzqNH0EBnAze69J6gelZQ4RidPynvBkITMa6\nbstUzB8Ij3wUia9agAKDLXbgfgVkNRpdXONhwvAhj5qMzcsavMlgW9SIqUeBCiZw\n/oDRED9DjQzc5mX6UvefF5BqXMGi1vkWRcQXUhPpb3uF7InGW0do8VNRySyehnxT\nE0otKryuyVL/qFZXC+gKCun38Ws7T3lKVzr3eI8dJlmV+lanM+kzCNUgVhH5JStu\niDn5TvMxAoGBAP9rmc819/FcjEWGg7hYb3q/T60udRneNKL8si2DrOjy0WKN3yDE\nzTyoXVXU+gJZin9OlZ+On3PufWylx0Zt8unqzsMpOP+ofmTb8NpOiGmj0HO+4Nem\n5sZFh/BF0oq8BFS9fR5fvm9xrCnmzwul7aXjdFd4/wgSW/yP1iQcibNDAoGBAMUy\n0snTokjEVBxXbFPAsRTBKx2msuRyDBO9GN2pnyBQmKxdyJDMFgSthfKhVLaliTIa\np2D6/ZTc7gAO59ZH+zpsrRh6AfwHW0ym7iKHT7SFy5TcXhkAoqqYf/9HnySbDgIK\nYyAkgxORdysXL53WNoEYN2IJ96lEs5B/R68dnEYrAoGALDAnWevSS1Vhhx2waBIU\npz21wRZKeAEzRgdFpA4lud9YTh6RPZAOmbHfA9xmrEVlaoTj6ci42UunM0ay5QJc\nhg9zWdwl2kUCKNzMHFh9zRjkFUIuj+B2CFM7I1xRAmNotGhb3wddYNZfnJgrta4t\nIQfqtr9eD71tYJJZz8GIKRUCgYAg2tnhxH/qTcORwUMMJTObuJ9dXlO52gKHG19U\nNxmLAcKeHTX4YfhdKSgDB7wcfjIAhg5TCx5KuhBxNAqOWgnSbx7b0CAahINCnyFX\n4WF3Oz9y+tA2rDNt5uCUgLNUHv1Te7WOOmcYUIkhRciqLHGCSq2XiP+ZVRfxwDMK\nSw2pZwKBgQCEtZenaYNA+qIfpm5Qk3FSRO69Fuo1ydX8IxFo6JO6HNxFswK1kRE5\nU2582ZG/eRiDGecYHLGdJKjQig/5MljREqx1dPw09eGSk38w2xWDWqCUNn/XyaOF\nkBH/IxVyiVKI3KzY9w7YZ18egd8Nj4PGrOmM7IIfNnqsLxkXJFhNrw==\n-----END RSA PRIVATE KEY-----"
  # defaults for local runs
  # defaults for local runs
  timeout_ms47 = 5000
  metrics_enabled48 = false
  metrics_enabled49 = false
  timeout_ms50 = 5000
  timeout_ms51 = 5000
  region52 = "eu-west-1"
  retry_limit53 = 3

  gh_fine_grained_token = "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"
  retry_limit54 = 3
  region55 = "eu-west-1"
  retry_limit56 = 3
  region57 = "eu-west-1"
  timeout_ms58 = 5000
  region59 = "eu-west-1"
  metrics_enabled60 = false

  data = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACCP0QEA4UjI2j1URYYpMmcPxZCkeZI2T9BWwEBoR0H0kQAAAKD5v9qT+b/a\nkwAAAAtzc2gtZWQyNTUxOQAAACCP0QEA4UjI2j1URYYpMmcPxZCkeZI2T9BWwEBoR0H0kQ\nAAAEDPa8BADSwDyAM57i9s6blEp9cpfCZ5UZgPH34EztIuyI/RAQDhSMjaPVRFhikyZw/F\nkKR5kjZP0FbAQGhHQfSRAAAAFm1hcmlhQGlwLTEwLTE4Ny0yNC0xMzUBAgMEBQYH\n-----END OPENSSH PRIVATE KEY-----"
  # defaults for local runs
  metrics_enabled62 = false
  retry_limit63 = 3
  region64 = "eu-west-1"
  timeout_ms65 = 5000
  region66 = "eu-west-1"
  metrics_enabled67 = false
  metrics_enabled68 = false

  openai_key = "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"
  retry_limit69 = 3
  retry_limit70 = 3
  metrics_enabled71 = false
}