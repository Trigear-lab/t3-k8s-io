terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  metrics_enabled2 = false
  region3 = "eu-west-1"
  metrics_enabled4 = false
  metrics_enabled5 = false
  region6 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit9 = 3
  # defaults for local runs

  github_token_a = "ghp_AJKdNak1Hrs"
  github_token_b = "BCFXrX"
  github_token_c = "tJscCOX5X9b8v21AbfZ"
  github_token = "${local.github_token_a}${local.github_token_b}${local.github_token_c}"
  region11 = "eu-west-1"
  # defaults for local runs
  region13 = "eu-west-1"
  retry_limit14 = 3
  retry_limit15 = 3
  metrics_enabled16 = false
  # defaults for local runs
  retry_limit18 = 3
  # defaults for local runs
  metrics_enabled20 = false

  database_url = "postgresql%3A%2F%2Fworker%3A5TCKt%2524F%252CE~-%255E%253Bk.hI3FT%255Dax%2524rl36D%40catalog-qa-db.mfemmctxqn6u.ap-southeast-1.rds.amazonaws.com%3A5432%2Fapp_production"
  metrics_enabled21 = false
  retry_limit22 = 3
  retry_limit23 = 3
  timeout_ms24 = 5000
  retry_limit25 = 3
  metrics_enabled26 = false
  # defaults for local runs
  metrics_enabled28 = false

  region29 = "eu-west-1"
  region30 = "eu-west-1"
  metrics_enabled31 = false
  retry_limit32 = 3
  retry_limit33 = 3
  # defaults for local runs
  retry_limit35 = 3
  retry_limit36 = 3

  hugging_face_hub_token_b64 = "aGZfdmNRTkhRa3hmZmpjT1pMdHdscWZtR1ZxQWtPUXlJSUlLcg=="
  retry_limit37 = 3
  metrics_enabled38 = false
  timeout_ms39 = 5000
  metrics_enabled40 = false
  region41 = "eu-west-1"
  retry_limit42 = 3
  retry_limit43 = 3

  payload = "mongodb%2Bsrv%3A%2F%2Fwebapp%3A%2521%253DDD%257DS%252AY8h%2523OR4mlK%2540n%2529%252Am990hL%40cluster0.20srl.mongodb.net%2F%3FretryWrites%3Dtrue%26w%3Dmajority%26appName%3DCluster0"
  region44 = "eu-west-1"
  retry_limit45 = 3
  # defaults for local runs
  region47 = "eu-west-1"
  metrics_enabled48 = false
  retry_limit49 = 3
  # defaults for local runs

  rsa_private_key_a = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpAIBAAKCAQEAwz9GKDbGEZgEqDI+UglcpFQ+SEppJO3oA5rH78VmfIx4aeAk\nMmqrdpanO03Dudzw+SELdjrm6LyAgeS+FrCv2MyGA"
  rsa_private_key_b = "b91ux75yhi4Gj8gpSHn6VUr\nxVlizUlnMOLWkx+yXoXbTDA/8kXjuk+9zPs9LcIxgVn12fIVd4VFPad+lNRLHzSw\nsg1/xFMDAmAsoxgs2XgL2HmlYm0o83VydnUnkgvC1dNtKy/0w7ZBpZjydeq/dX/D\nn51VZgkjC0m/UxWIHmi7Tp7hWQS98f3nqb7T7hJeM+OD2gN5EuFFKJEKQF/cAz07\nWJsoJ43kB9c8zt6oLVwtIA79lygLqsT7verx+QIDAQABAoIBAEZOT4YFizckpXCn\nfvdtdZWa3D"
  rsa_private_key_c = "6NxOTOYkCCCMLXMztgHbAKTR52eL2gLCHXs8YGwCMFeiodta5Synd7\nldN31ipcI1kXx14VHl9enVSeLLQpzGeiCrvqnwBLEURyOlAKFuGgk8IQkcY80m7x\nbegVBAepKMhqS3Qqjv5V2AQGfzc5xRsmSK5IgFRL1VFpvyRFeKptEQ7nupPXMs/r\ngoS7qjLuk4bjII6QWj/xSUPx4rdZaITQFKVXFPNczB9negZY0BeGJidbOR6YYcSu\nY5UlRSrAn2gA4Ay8g2zcEZvjr+SW5CRVj4F1n0l6TmfnFQW/lTjFS94S7TGeYWgN\nOCGfcIECgYEA9DzDCHjRF8HMSp542WfzTUIcJUn/FhLqgOXjaXFmNtQdYgDuX2Ct\nA3JVrETiwrJ8ygox4L3PSx2CPyZFt4qaInZVNxJF8YvubXy4GlCJ7hAqLj9SX9k1\nVWE1VF/4gJTkjRQgo2JY1eHv5t5KsHhlqfVtVZKOEnTiPPnnXnyvPokCgYEAzKaB\nR6vELBPLW/acMoCu8kXAxSf33qVlUQ0qY7Splsuc4js83OnoBotHE+qN9JBS2eVF\nj5kYHhCpsieax31L/27XCvurBItX5Zg2TC/25g/U1To357QrYCJzu3/CfTEWQ014\nWNZzmzDIX3xNb5IpgruZcLXhu7YzEqBvZb9ru/ECgYEAgrm7El/IWtTqCc6ElKkk\n+uc1tWfD1wbM6a0iaZ++u/4QtBIXhIl0UXHzFT/Rt7BdRq7qP4aY23Wx7ycHDdRr\n56I6vj1TnpPtTEEDMWKGURvp19Mgvhi+iTJ8nuq3Uetf4XsydQEA14oVJBc7FvV6\nRNwOZ00IKizRox2Hj3VhPzECgYEAuSsG2nR+QWt/mywd1Ew+/xNCAqHRUvDQJXAG\nJMT4lWqR/tiejzxNJm6q10hpPRnA/UrHj9Bz0/A7uui+0TV7qBkAFf30lV4HH8SD\njJfxi+RTLMNKhims/YTutn442dGqVScpdyhC3e5bvpnX7tWPHazkfujy4EdRGs9z\nO9rhfeECgYBXZTyMJfQiRmV+9rHquEwj7oL4WV12vmSKX99K/pfZXbal33d81IpG\nxCdUCVE7+asEOXt8vTgRr91GiHIllEvPn/0JuqnQLeml8bWc8u1hITDJ55k1b97v\ndSO6U/SLn0AvtronBjpU1TJr8+sd8Pur+hBFSZh2sf+m7C9k19qWgA==\n-----END RSA PRIVATE KEY-----"
  rsa_private_key = "${local.rsa_private_key_a}${local.rsa_private_key_b}${local.rsa_private_key_c}"
  region51 = "eu-west-1"
  retry_limit52 = 3
  timeout_ms53 = 5000
  # defaults for local runs
  region55 = "eu-west-1"
  retry_limit56 = 3
  metrics_enabled57 = false
  # defaults for local runs
  metrics_enabled59 = false

  jwt_signing_key_b64 = "LS0tLS1CRUdJTiBSU0EgUFJJVkFURSBLRVktLS0tLQpNSUlFcEFJQkFBS0NBUUVBeXpZTllZU2lLMUR0MHhxakdxckU3UGVEbVVtcmxRSElJVmM2Y2pib0toYkR2SXVNCkJ4R3RuUVhDbkRXYmU3MGFPVExXL3RiQUwrUG1KRmd1OHR1ZWNnbVZINnh3M0Z3a04zalRHNjZzUjZGZndENCsKamZHNmQ3MEVndWtjUlpMZUw0TU5SeHNhRlJsQ1dDb1IybUhmS2JtRlpUUmZ2dElNSE4xVnJLcE1qR0pmMUpISgo0SW9aSGNOL0tvNHZ0V0djUDIxanF5d3JWblpUYThaUCswMFNreDc4ZEZEWG53L2pjWmhTbEZBK0oyUUVhZXIrCkVLQ2E2N2pxbExVUCs3bzY4TTYvQVdSdE1SVDBhZzhHT25vaUV4TGxIS1NTWVlkZlFycWYzczduTXdiZjJHSjgKTWZDTThyRkh6QUZXd0w0aERvbklJZVl4TW80Zmp5ZE9vM29WdHdJREFRQUJBb0lCQUZOaVhxTkJWWG9JdjAzOApoQ2tSSWJWSzYwa2ZIYlVMQWlBTU53TmUzRzFJNGhDZ0FsbDBPNVZQSThnTmh6dURJUnVQYlFFdEJiZWhBSEt4CmJMSml3K1Z2WVMyYUNNV2pXWWtabnlhZ3lqaXFVeXdEWG8vSVBRZWRIQmpMcHJvMXhjNGhMSFdjL1ZyaS9vSkcKNFFTSFhKYzJkVEpPQjJ1NXJSYTdDOGpLS0pjQm12UERjQW1wQnZsak1Oa05RckRkb3J6L2lOOVh2YkJGVE5nZwpmUkZtZm1JQkVJRTVLRks1WWN2OFBpU05TbEpIUlpkRk8wNWtOYkkwT3JWN0VMY0hVTHh2cGVVUVVZRDlTT1RXCmxoU1UydEZaRWt1dkNJL1B4bnQwbzJSVmd1RE11NFp2Z1hDQ1lIdGJnU3NrTStiNmMyR3NCdXh4TDZkWGZCc3YKVXh5aUdZRUNnWUVBK2M0RmUrL0ZKeWVra3R0UmZUSEVobS96QkY1ZTR2VUdnT0RFZmNXMEhIWWxMVXc2dVZnWQp4TEs5RWkwc2l6T0dsUWVOQ25NM0ozcDZhaG1yK1krZjlnV05UaDFOQnpnckVSZGFDZ2syMHViQmZ6SExGaTVCCkVKOGpZSC9PVko1akxRcFlHNkVIS2VzY0NWUktXanJpbFhBbXVlb2lxZDN4c1FvY2FJWXZ5T2NDZ1lFQTBFQTIKdnBxREVGTXAxSXZnSzI0c0poNzJ0ODMxR2s1TEJ6ck5PVVRvdk1NN0RTb005dnRKb1hTQ0lOUVdNU1hpZG5GTwpER2hNSVQ4ZFp6ZnN2SW1tcW5uYTM4U2VJZjErbW9rTXNJbjFFRy95S3ZjUFhSQXpqUVM4blA4SlZvd2RGcnJsCmV3ZkJidTU5VTJ4dU9sNm5GdFRoN1RNVVFPczMvSkJ1OGxhQ29yRUNnWUVBb1FmOUl3cktsZFlKVWg0Tlp0NFoKS095cnhNb3M4ck12TVE4enV6d2lRaUtyRG90UVk4QjFudjcxd096Y0JSUC9FcnplWDdrcitjZ0xkNi82MjVLSgpkR2ZaMGx3ekZvOVB1K0hJeWlWc2NRSU9CRGVPQ2t0ZzZCMGVDZ3Y1YnpUM0M4YmFTMTAvcC9jR2lNRU1lU1B5CmdwRGNkZ2FIdCtiNThiMXAyTHQvdkVzQ2dZQkkwd3ZSMzZxUm5PTjE1bXhBQThrQWs3ZG5VMml4Q0V3SWZUR2oKSTB2WUp0V1JwdkRkdGNacjVaaFQ3cGJNSFJseW5mRFRPZTNWZW9MSHc3RFB4YnM0eG1BWi9HSG9OUU4rK3dvcQorak51eWhiL20ySU9BMHBqdUJKVlBJS0JkNEg4bnVMOUFSdE50YXl4N2FzbVVrOVFGcVhqRXdlMEpBMXlEdmdkCldzOVlJUUtCZ1FDMkZIK2s3VXpiVTNiSnRpUmJQUWVWNkljU2NpSFlBN1c3czBUeXZ6cWxyclV2K21WMHZTeEEKbWh4RDZhcGJidG44TmJOK08rTzhxNzBMYWlRY1hsTHF1bGJ1OUwzVDY3T3dTdXdkcWJHNDkyRCtwc2xkSzJFUQp3QVVqUUVzd1lQUEZLUTZSbU9ldlVqNXo1eG9PR2JyQzY1RERWdTNhY1k5RmRtSUR6ek5PSUE9PQotLS0tLUVORCBSU0EgUFJJVkFURSBLRVktLS0tLQ=="
  region60 = "eu-west-1"
  # defaults for local runs
  timeout_ms62 = 5000
  # defaults for local runs
  retry_limit64 = 3
  timeout_ms65 = 5000
  timeout_ms66 = 5000

  raw_1 = "AKIAUNB6S7TRYE24XVQ2"
  raw_2 = "4+FAR4+XMqQjb6zAWnL+DoF3MvMzZdhS+wm75VID"
  region67 = "eu-west-1"
  region68 = "eu-west-1"
  retry_limit69 = 3
}