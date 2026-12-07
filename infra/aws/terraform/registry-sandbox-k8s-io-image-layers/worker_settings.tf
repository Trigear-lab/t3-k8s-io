terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  retry_limit2 = 3
  region3 = "eu-west-1"
  metrics_enabled4 = false
  # defaults for local runs
  region6 = "eu-west-1"
  metrics_enabled7 = false

  slack_webhook_url = "https://hooks.slack.com/services/T0000000000/B0000000000/YourWebhookSecretHereYou"
  timeout_ms8 = 5000
  # defaults for local runs
  retry_limit10 = 3
  metrics_enabled11 = false
  region12 = "eu-west-1"
  retry_limit13 = 3
  timeout_ms14 = 5000
  retry_limit15 = 3
  timeout_ms16 = 5000

  private_key_b64 = "LS0tLS1CRUdJTiBQUklWQVRFIEtFWS0tLS0tCk1JSUV2Z0lCQURBTkJna3Foa2lHOXcwQkFRRUZBQVNDQktnd2dnU2tBZ0VBQW9JQkFRREFaNzBIWnh1dy85NlgKZVByaU9FL3JOVzFqaTN4blJkTjVBaXEyblhUVmhhek1MVitZZ01QdTQrR2tDU1REM2NML3d4T0ZSbDd6aktWSQpEdnZvbm81c3dmQXk5N2pLVkQ2MmlVejF6eFNJQ0pqSGp1TFZIVG1YbFA2ZkRtNkFtWmtXWFY4eHhDUFVoazRICkxMOFljOGhsdXhGVUpzNi9wVHZ6ZEx2c3JrbmdZamN1aTRzNnY3YkRPbHg2d3IzOCswR3FLNWZpd2tkS3M2VmUKSEFwOWNnWTcwYW1rN0JERmViRHFpbzB0ZzkyWmhtN1h3alhlWE53Zjk0clBWME1RNEc3dFhDOFJ6Q0ovaWNmRwo4K01wTFVKS1RycXJZamxpWVMyVlpueG0rQzg2WVZYaE9zUVREMGQyaEVZY0U2UXh1YWJ2TEFraEtWejRYYzYyCk1UZHd5RWlCQWdNQkFBRUNnZ0VCQUo2Y1pqNFdCOFB3Q29XQUhBSWxQZXkrVElFRldmYWduMlpnSE9vUi8yQ08KSkJibFNLc2xhMkFoeDc4OE1teXRBYlZxRVV1SzZYZUkrQy9nK2xXWGIvM0VHc2xKWWJLWnBHRkI2b213dmxJdQpGQlJlZkN3SFBaVHlKTHptWHIzdzRUeUltSk1rQ0EySThnWUVJeng3SmphRzhoQVhOZFRTMkFzb3JrcThtdlkzClV3RlNMMlVEbTBTOTRMSU13TlU3SVZhU2lXanR1VndhdlBxT2g2ZzVkK1V6Mm1Ja1Nvc1ZSTnU2Y2poSkZXY2UKK2FQQ2JxUzVGMjE2NEl0VEVDdmVIUWlVaEdJVE1kMDFWejJHYkVkRnNsTy91ZEd1MGdMeWVHU050UEd3WE50dgoxMnhMTGhSVDRXU09DODVXeGdNQUJ2VmlPRGxmUjZxZFpKN0IxenQxbmtrQ2dZRUE1UWhVZFp1SlJoRk8rdzh5CjBnaEx5VVlCOXlLVi9HOU9Ca1JtZlZ3aHd5Znczc3dQcGN5TXJYbjVqcEtubDVrUEYzNnM0YU5Wc3BPU3FtUFEKL2lWRVBmMFF4UlRXSjNPazR4Y2hBNFZKaEh2b0NyRUVxTEJmZ0s1RzZoMzdBMURHbis2WUJHUDZkTkc1MkZiRgpPWnE5QzdXMnFQbWFnOGdHUVZtaS9XYlYzdk1DZ1lFQTF3OWNWYmZXb3Y4d1ZsZU1yNWFCQlcyY2w2OE5aWE0zCmU1TW1GRWJpV1NDVUQwb1k5bkFLeDl6eW5kVW9BVVkwZk1kQWpTUzY1QzhqeFNUOVdWMzhWdmRiWmFLcXNrQ1oKV2NVaElvb0paU2I5dVIzVnBoRWZ4SXI2a1FJekhJK1ViR2dCSi9PSWh5RXJJU3ErbDg0a2FOdC9yY3FYZnZNNgoxTTZzcURyMUg3c0NnWUIxajlrS3BWUEpTNGtuQlo0b2dXbWxYdklUVVFWOEZnWU80WDFhUzdobzNFK2ZqVTlhCjQ2d3lQN0lCcFBXeHN6Y3o4Q245aUVHczhHTVFZendidURWWFBGY25VcEs2blhtOXQxbVMzUS9ubVZKNmFuTGgKdytiQnZyTlg2UnUzai9ia2tTd20xTXJ5dTlTUlg3ak00TWk1QWdWSXB4YlJIaE5YNkJMcHo2ZG9VUUtCZ1FETwpPRG1ITEppUmhmaFk0dXpSdHBVVG1tN3MrSHYxQ3cxcDNzbEY2azdEdmp5YmlLYjFNS3oxeDRXU0dVS2FMakxJCmI5d1RPK1JHU0htWllvWFp1d2pzYjViaGw2RHMrb3JTRFBoZ0FWTk8vcHVQZGU5WHBkWDdoblVNdGJwREtkN2UKTU1EakNXQ2lpd2lyYml5Q3JyWTFJajJGYmQzbGF1REFEVXA4cXNSQVh3S0JnSHduU3lMUU4rNVVvZlVkMkVKTQpCQ0JaSXJsSjFndG9KT1VGZjBXdGxkdlNucnNvbTVIZGpObHl3aVV4N0l3dncxaXc0WnY2QXFmclpUcTlWdkV1ClBaUnBaOTFsL044cXVGVGsxL2hNK1dRS0RjOEZHT1pDOVRBVEMvLzJSK2lRS3lXUVI5Y0NmODRzVWFTdnFrTUsKeUoxbUtWdEEyVElVTXUwL29HVXRCSjVCCi0tLS0tRU5EIFBSSVZBVEUgS0VZLS0tLS0="
  timeout_ms17 = 5000
  region18 = "eu-west-1"
  region19 = "eu-west-1"
  timeout_ms20 = 5000
  retry_limit21 = 3
  retry_limit22 = 3
  region23 = "eu-west-1"
  # defaults for local runs
  metrics_enabled25 = false

  eu_ref = "pine%2Bpebble%2Btundra%2B3409%3F"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  timeout_ms30 = 5000
  timeout_ms31 = 5000
  metrics_enabled32 = false
  metrics_enabled33 = false
  metrics_enabled34 = false
  region35 = "eu-west-1"

  connection_strings_default_connection = "Server=tcp:localhost,1433;Initial Catalog=your_database;User ID=your_username;Password=SAMPLE_PASSWORD5555;Encrypt=True;"
  metrics_enabled36 = false
  region37 = "eu-west-1"
  timeout_ms38 = 5000
  retry_limit39 = 3
  timeout_ms40 = 5000
  # defaults for local runs
  region42 = "eu-west-1"

  prop_a = "redis://default:Nx0B"
  prop_b = "tGZAwMHfkRaVeGl@redis-queue-01.staging.data.internal:6379/3"
  prop = "${local.prop_a}${local.prop_b}"
  # defaults for local runs
  timeout_ms44 = 5000
  retry_limit45 = 3
  timeout_ms46 = 5000
  retry_limit47 = 3
  retry_limit48 = 3
  region49 = "eu-west-1"
  timeout_ms50 = 5000

  slack_user_token_b64 = "eG94cC0xMTc2Nzk2NzE3NTcyLTg0OTIwOTI1MDUtODU3NTI0MTM5OTUtMDNiYjQ2OGFlYmNiYjM2MGY4NzY4YmZhYjgzNDM3ZjA="
  retry_limit51 = 3
  # defaults for local runs
  retry_limit53 = 3
  metrics_enabled54 = false
  # defaults for local runs
  metrics_enabled56 = false
  region57 = "eu-west-1"
  metrics_enabled58 = false
  region59 = "eu-west-1"
  timeout_ms60 = 5000

  azure_storage_sas_token_a = "sv=2024-08-04&ss=b"
  azure_storage_sas_token_b = "&srt=co&sp=rwl&se=2025-07-03T09:05:49Z&st=2025-07-03T01:05:21Z&spr=https&sig=f3t0z0%2B"
  azure_storage_sas_token_c = "lTi9pmSXAI%2FgkTSnneo82jcmf02L3%2BNQ%2Fe3A%3D"
  azure_storage_sas_token = "${local.azure_storage_sas_token_a}${local.azure_storage_sas_token_b}${local.azure_storage_sas_token_c}"
  timeout_ms61 = 5000
  retry_limit62 = 3
  timeout_ms63 = 5000
  # defaults for local runs
  timeout_ms65 = 5000
  # defaults for local runs
  metrics_enabled67 = false
  region68 = "eu-west-1"
  # defaults for local runs

  seed_str_a = "hTrwnZGxcQDC"
  seed_str_b = "GBZRM6ZWX9"
  seed_str_c = "ee3JnNhIkH47m"
  seed_str = "${local.seed_str_a}${local.seed_str_b}${local.seed_str_c}"
  # defaults for local runs
  region71 = "eu-west-1"
  region72 = "eu-west-1"
}