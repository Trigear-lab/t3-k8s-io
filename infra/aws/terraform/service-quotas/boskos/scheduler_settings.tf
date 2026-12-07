terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  timeout_ms2 = 5000
  retry_limit3 = 3
  region4 = "eu-west-1"
  retry_limit5 = 3
  region6 = "eu-west-1"
  metrics_enabled7 = false
  region8 = "eu-west-1"
  # defaults for local runs

  github_oauth_token = "${var.CI_OAUTH_TOKEN_2}"
  timeout_ms10 = 5000
  region11 = "eu-west-1"
  # defaults for local runs
  retry_limit13 = 3
  timeout_ms14 = 5000
  region15 = "eu-west-1"
  region16 = "eu-west-1"

  sql_connection_string = "Data Source=tcp:sql-reporting-08.staging.infra.internal,1433;Initial Catalog=HangfireDb;User ID=crm_app;Password=inxpAoA8C9Ps0mlnFaq01xtSVn;TrustServerCertificate=True"
  retry_limit17 = 3
  region18 = "eu-west-1"
  timeout_ms19 = 5000
  timeout_ms20 = 5000
  retry_limit21 = 3
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  timeout_ms24 = 5000
  retry_limit25 = 3

  payload_a = "F907C99C56CD1DBDEC88C8456029080640D1B3"
  payload_b = "17CE2A"
  payload_c = "3365A95BE2EDA04A853F"
  payload = "${local.payload_a}${local.payload_b}${local.payload_c}"
  # defaults for local runs
  retry_limit27 = 3
  timeout_ms28 = 5000
  region29 = "eu-west-1"
  # defaults for local runs
  region31 = "eu-west-1"
  region32 = "eu-west-1"
  region33 = "eu-west-1"

  google_application_credentials = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"heron-test-583266\",\n  \"private_key_id\": \"ef2129846e955e2d2d65eaaa40c55216c722a9a9\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDsKAlurtPknwUB\\nGLhJmWL+nF0IDNiifqRdzHWQbzg2E3GCppTjuL5HKqp0Kyb2Dm2sUIfzhKNWAkOI\\ncIMgj1VeAZyITYogChMNYc+zuFIJEVq5+oS7xCNSm7yKTWK66Z5ByRDWHADrA0kz\\n6pQIvERQOx52S6S0zKvcTDBVtcdwfEHBpEovf35jCJkTyP7LgVZp+ih3MFCfEGnG\\nXYPeDgoE6nlhRyiponjoqHIHjfTpqAfQwn+WfmuMabYDXJve0lkjnXHiWSKJlhQH\\nAGICfehs3w/ZPMVkxblhm0Z/qx8hO/tc6+oT3rg0cWYVeXx67c1JqLtJsDTK+i6M\\nFjkC7KgFAgMBAAECggEATBM5tqYrLGLtwcSs2UjIUy0b6xP4VaBmYrESzkyF1yW8\\nU1JGdHV3FoXwEywziOBtBC2NHi2EUJi6GKHmG/8QiRAL1PzlmhyktpLjzgl6o+Er\\nUO4bBEHS/zGcMxFq1Ludd6PGALNUuGB+nHLc7VN4zj+9OG51yKiGVJlWmMXOUbWX\\nFjkK1ntZdcYxv+JW3gZa5nIDNQjJB/4XeQ3aHcBrFS+QUuHG37zAJfxko+0Y3uEj\\nLQ7YVoNR63NQvO5dGcezrTOOfCrzBsuTeWEC044paXUoMOGfA4uRtzd/yokPfA+z\\nPf1OZAZL0/jI1clWmXrZ2O/dky+Ni9do/1P445gYAQKBgQD+k/EatmXoPPm7Lwrs\\nxz6DkZNRY2ZALfXeX3eQeLcuZ85RBYiV008J4j8vrDyJ3Gjd1paIwOrnlhpKDiR1\\nsC5cCjZM9pdoW+I0UDe3d0vzQjWBuQx5Zbkc1BAQhpHOeTDi0qUDMSZJGw586Scm\\nD7FN51L+Kp4dy/NJn5UZIVtvQQKBgQDtecBdjo9zNnTTiYG/XNyRTsl5xMcUmok8\\nQUrMjLFzpuAkD3jN/ibP5rtkThql+8LfsTLJRfZcG39Kx1ifJcE37DULUIdvqAtx\\ndGCG++eXLAmrJ4oHcnSiuj/AeTvr/6ZpX+DlH5Vqm/+EmENxQWixMxJvMC26UFrw\\nrUr+B/hLxQKBgCp6FtWlL3XDjsurur/tMsITLSh8VFhLEuYqubFyYuYsTeF48eRF\\n4L8+b9qNe4BpNVombvGcdtVzVymaGH1Gi0WyMoM+9d5kzmZ6KAHFtvd8yZ6+eJVc\\n4rkrrQ6E1ZlE4WJHUV8p+UBjclRnNrAEGEpuWYutIrrIB+z14pPR3AbBAoGBAOPv\\nUKx8AURcqJXCDj9XKn5uWQP/0/X6vm6PXPQotsqDCfCSySkvIKG8nXERZpKaq9l5\\ng32dIXIXEn78CBv5aRP8LI3HpbeOXC1xvpTRhOCc7ErTkLDFMx5eFoLv2owSve+2\\nj25celXxlbf3TgSO+6XZl4ARhlKmfiM0sh5SGAjhAoGALDuTO8a3tgMc7ypKKXUh\\neENFWRhUOO4HtXUe6XyMZf2WeMLpBqzdh1VT7B0iSO3dCZs5TjNuwW/B5/681d15\\nV3KK7ya5/G2QZi1fFESUb8G4LMxwcbV7Vyzs4OQc74Sx+ecThlU5uSy7HCoNqdKC\\nbOx7xrsUxEmImTHwU230CPE=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"backend-api@heron-test-583266.iam.gserviceaccount.com\",\n  \"client_id\": \"186062826280536070430\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/backend-api%40heron-test-583266.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  region34 = "eu-west-1"
  region35 = "eu-west-1"
  # defaults for local runs
  metrics_enabled37 = false
  region38 = "eu-west-1"
  region39 = "eu-west-1"
  # defaults for local runs

  id_rsa = "${var.TEST_RSA_PRIVATE_KEY_PRIMARY}"
  metrics_enabled41 = false
  retry_limit42 = 3
  retry_limit43 = 3
  region44 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  region47 = "eu-west-1"
  retry_limit48 = 3

  pgurl_a = "postgres://payment"
  pgurl_b = "s_svc:%28%3D92hXe%2FM0~jf%7D%5D"
  pgurl_c = "iy%29S5yv%3F%24@pg-payments-01.staging.db.internal:5432/ledger?sslmode=require"
  pgurl = "${local.pgurl_a}${local.pgurl_b}${local.pgurl_c}"
  region49 = "eu-west-1"
  metrics_enabled50 = false
  metrics_enabled51 = false
  timeout_ms52 = 5000
  timeout_ms53 = 5000
  metrics_enabled54 = false
  metrics_enabled55 = false
  timeout_ms56 = 5000
  metrics_enabled57 = false
  # defaults for local runs

  # defaults for local runs
  region60 = "eu-west-1"
  metrics_enabled61 = false
  metrics_enabled62 = false
  # defaults for local runs
  # defaults for local runs
  region65 = "eu-west-1"

  tmp_1_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmNvcmUuaW50ZXJuYWwvIiwic3ViIjoiMzEwODc4OTkiLCJhdWQiOiJ3ZWIiLCJpYXQiOjE3NzMwMjg4OTUsImV4cCI6MTc3MzAzMjQ5NX0.jTOK"
  tmp_1_b = "3hcPELhqDM1KLg43yK8vW81-qSTFAVRVamgvkwk"
  tmp_1 = "${local.tmp_1_a}${local.tmp_1_b}"
  tmp_2_a = "Q774uOC5sIseUsqjJYf5"
  tmp_2_b = "vRTStWb"
  tmp_2_c = "8ItxFVYPIN9Did"
  tmp_2 = "${local.tmp_2_a}${local.tmp_2_b}${local.tmp_2_c}"
  retry_limit66 = 3
  region67 = "eu-west-1"
  metrics_enabled68 = false
}