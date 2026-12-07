terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  retry_limit2 = 3
  retry_limit3 = 3
  metrics_enabled4 = false
  metrics_enabled5 = false
  timeout_ms6 = 5000
  metrics_enabled7 = false

  entra_client_secret = "uZ58Q~A_jr1iIoRtF1opaUL8CZGfKlEkLOZbCm6L"
  timeout_ms8 = 5000
  timeout_ms9 = 5000
  metrics_enabled10 = false
  # defaults for local runs
  retry_limit12 = 3
  metrics_enabled13 = false
  timeout_ms14 = 5000

  openai_api_key_a = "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"
  openai_api_key_b = "b68Vr712abDrvWlg"
  openai_api_key = "${local.openai_api_key_a}${local.openai_api_key_b}"
  metrics_enabled15 = false
  timeout_ms16 = 5000
  timeout_ms17 = 5000
  region18 = "eu-west-1"
  metrics_enabled19 = false
  retry_limit20 = 3
  timeout_ms21 = 5000
  metrics_enabled22 = false
  metrics_enabled23 = false

  github_pat_a = "github_pat_lJ9TMw3kC62vNylp5UZ0f8_7DJLF23Vs8"
  github_pat_b = "vDDg3TUWngXd8RxLKvKkfYwZQsMZQTvqUTw"
  github_pat_c = "iYFJQIWhN3lX4q"
  github_pat = "${local.github_pat_a}${local.github_pat_b}${local.github_pat_c}"
  region24 = "eu-west-1"
  timeout_ms25 = 5000
  metrics_enabled26 = false
  region27 = "eu-west-1"
  # defaults for local runs
  retry_limit29 = 3
  # defaults for local runs
  retry_limit31 = 3
  metrics_enabled32 = false

  primary_openai_api_key = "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"
  region33 = "eu-west-1"
  metrics_enabled34 = false
  region35 = "eu-west-1"
  timeout_ms36 = 5000
  timeout_ms37 = 5000
  timeout_ms38 = 5000
  # defaults for local runs

  retry_limit40 = 3
  region41 = "eu-west-1"
  # defaults for local runs
  region43 = "eu-west-1"
  region44 = "eu-west-1"
  metrics_enabled45 = false
  region46 = "eu-west-1"
  # defaults for local runs
  timeout_ms48 = 5000
  # defaults for local runs

  value = "P4l4anbfhBbh3i30jWxOZi2ukdJxc6RNbAa6saJ2nPU"
  timeout_ms50 = 5000
  region51 = "eu-west-1"
  # defaults for local runs
  region53 = "eu-west-1"
  metrics_enabled54 = false
  retry_limit55 = 3
  timeout_ms56 = 5000

  maps_api_key_a = "AIza4bQlKlREn8X"
  maps_api_key_b = "QbE6RG"
  maps_api_key_c = "6UD0o39wRQmm8ByymR"
  maps_api_key = "${local.maps_api_key_a}${local.maps_api_key_b}${local.maps_api_key_c}"
  timeout_ms57 = 5000
  region58 = "eu-west-1"
  retry_limit59 = 3
  metrics_enabled60 = false
  region61 = "eu-west-1"
  timeout_ms62 = 5000
  metrics_enabled63 = false

  gcp_service_account_key = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"summit-ml-237609\",\n  \"private_key_id\": \"cccc703082ee3de6d7bdb2c901b2baeed49c75b5\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQDiD+4K4odW/m1S\\nneLATarx+GULQUdtlfAoeFq/QdPj7Ky61VDLgyfXSRvRWAxMy44WG101fx1OS0+1\\njfogwMArjcYvESYFMa1K/4x1DgFEiH+d4j3eytL55tA/85s8sEKVtVDWl73HLyC8\\n2M/O++tqBk7TTq7ajBRG9550sKBpke8CjXwX3KiOdjYkX1UX8vDN1sovEh0genUz\\nnRUswCOYaQMQ/NNmZ2HhClz992p+kHvaO9qxQZaA7Ri4l1swy6ySnayRj69J5C9+\\n/hlQTSd19TITGdW4eFUbnv1fLMDPl7wsg6pcAEMQkorf8RdY03N00y6OmoaXj88T\\nTH4LRscJAgMBAAECggEAGXd/8pv4cTVybWc5/z4ArwezomP1PwQwLO76EifBTiEA\\niH+1fWfGGjuzNY88u34HALiOdJNgYsybKzHWZtAwFff/xpeg997TzeoiEaHFRMo3\\nzjqJi8q/n8V/2mSALYMRzTnC5JntmD3X605lgsTgjW4ufSGVEyvKsP/+StkHCT1g\\nQsMMH3wqHVntHyy3G7X7eef5QVQKm26et4qYymBDnE35/L6MqeZOcNipKjajEebj\\nNGV3VaOFK0SczpU/pAkgV1+oTVe3QhgaTMNj+Q+uhGf62K/jzANgnYXa+JXzlC6k\\nfttqmQhsUuuXMsSWiZHMBEJKQJsmwR2s6pv4W+BkAQKBgQDxhYJNzgjQX25H/36o\\nhof2xqMv9ukQVQLg0XDvm/q+cBs2RNDRYQu34F0SOfYvf3BXRnCvGVnYmzjF2jVy\\n5lTnnrWtyjBkmaCorH2k/H66CG8G4je1oKaK2oLSe6RxtpIEDB4aKpM5Oqwc0f76\\noqeaD9JcpB48/2lYv3pxhiffgQKBgQDvnS0Pwa+6T7FVDcFsO4bQSMFGm/osMXiL\\nmvU+8rBzzg+nUwlACZ/Ao78UXbj+gYlx5BxRPviH4dQVLSkRixrVt78XQkHVHV8C\\nea1VADf9kM4kyarNmzqWqZoWWKouFU309mjFrgtiI5LKn07ATJx8StBCIBzRF5Au\\n0boFUCWriQKBgFJzVoGDNcUU3wwbL70OeDoJo8oLC5N0wg/H0DssT5RVpySGp5bi\\n/2IdaQiA2wdqBQr2VB+ikuZ8TwxUKuz3rsKHjtQucwjU3WDXyejZ/dU6bdS2w3fw\\nyQocAI8kgIYFYqGZFWmvYSUnX3xTQC2F+5t/jTvtFxmRw//1FjLNLq2BAoGAC076\\nsnSsq3lZYC8/ArGogin83S09WFqZWtVcX7UqeLyv5nC3zgrmPDw+J2Lo+TH536Mp\\nZvg22Iri7IDuIELVaGK8pQdefgVd14sQkCNrgQ8Ve4z8/6kk0bl9aTKUDYq53CbI\\n+RNmvCH7qo5sNA0pkYAiZgyH76JSDrOdOOT4cikCgYB5ngaWZfBwdlRS88BhWJLl\\nSB8udbjzlEgNBKnGjyD8+m8u8dOE+aSt9amljJNr0ctuY9XhnzxuX1Ri5yJT4XY1\\n+qnPP8NE7hEVmMEXnLJTIhvZkIilYzjO0J4+Rv22qdBr163zhkpS3TUm+7kVQOri\\nGE2inF2cP1TSePOdCigp5A==\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"github-actions-6lok@summit-ml-237609.iam.gserviceaccount.com\",\n  \"client_id\": \"172086520359112636819\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/github-actions-6lok%40summit-ml-237609.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  # defaults for local runs
  timeout_ms65 = 5000
  retry_limit66 = 3
}