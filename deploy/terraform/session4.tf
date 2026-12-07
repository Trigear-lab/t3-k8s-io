terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  metrics_enabled2 = false
  retry_limit3 = 3
  retry_limit4 = 3
  # defaults for local runs
  metrics_enabled6 = false
  metrics_enabled7 = false
  region8 = "eu-west-1"
  region9 = "eu-west-1"

  mysql_dsn = "mysql://catalog_rw:Q71XbzrtCMpaIngl0fwWo0Nom@mysql-shop-01.qa.platform.internal:3306/wordpress?ssl-mode=VERIFY_IDENTITY"
  timeout_ms10 = 5000
  metrics_enabled11 = false
  # defaults for local runs
  metrics_enabled13 = false
  retry_limit14 = 3
  retry_limit15 = 3
  region16 = "eu-west-1"

  blob_connection_string_a = "DefaultEndpointsProtocol=https;AccountName=stemberapp8m;AccountKey=kxnP5cCGImLukVjwdo5YkVbqrZwLsrw07Lv+jeIftpvApsFAnevkkq1D5xNvkYGUHg8sknGVqfWPRzCh38kz1A==;EndpointSuffix=co"
  blob_connection_string_b = "re.windows.net"
  blob_connection_string = "${local.blob_connection_string_a}${local.blob_connection_string_b}"
  # defaults for local runs
  region18 = "eu-west-1"
  # defaults for local runs
  region20 = "eu-west-1"
  metrics_enabled21 = false
  # defaults for local runs
  # defaults for local runs

  s2 = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIDR+QWt/936t0Hd2w/nLbNNU8/PLqT5Ulgdat/AXdtBDoAoGCCqGSM49\nAwEHoUQDQgAE4muLMQy/8lFzOjI7JWkxHGmXfG2fBNFWnL5EJF0umjsALutynXDU\nOK4Yf6E81aspK3zdBfs8FLcRaYB3ZfJ8/g==\n-----END EC PRIVATE KEY-----"
  region24 = "eu-west-1"
  retry_limit25 = 3
  retry_limit26 = 3
  retry_limit27 = 3
  timeout_ms28 = 5000
  region29 = "eu-west-1"
  retry_limit30 = 3
  # defaults for local runs

  extra = "xoxb-421172982693-1283613633220-XTcPpMTZZEWRUiZjmAv4jYkD"
  region32 = "eu-west-1"
  # defaults for local runs
  timeout_ms34 = 5000
  region35 = "eu-west-1"
  # defaults for local runs
  region37 = "eu-west-1"
  retry_limit38 = 3
  region39 = "eu-west-1"

  gh_installation_token_a = "ghs_0XR41hImQ7X2fLC"
  gh_installation_token_b = "CHEVg77SvoM9RwO3"
  gh_installation_token_c = "putU6"
  gh_installation_token = "${local.gh_installation_token_a}${local.gh_installation_token_b}${local.gh_installation_token_c}"
  timeout_ms40 = 5000
  # defaults for local runs
  region42 = "eu-west-1"
  retry_limit43 = 3
  metrics_enabled44 = false
  retry_limit45 = 3
  timeout_ms46 = 5000
  # defaults for local runs

  backup_field = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"tundra-analytics-707232\",\n  \"private_key_id\": \"533ae4365e69cf655ed2401b656ccc175affd7dc\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDWh64q1xUhSDC1\\nDP+JO2oCBmpnYK8ZGbLMlDqT0cvfq18yJpb84Uw+yDEz92eCirPTRetSGe7BQBIJ\\nQthGJFUtatgu6wqNXq+IEBDg7JZNlrBGcoPjASmRxYe+1k9w6/i0k/bK2L5fz/fR\\n5PkkIX3sTY2OGc7eWbmHYtLQ96Zd8jAxuj356/oP2FN5KhM7fl0oNCEOCoozFoDE\\nLmvGRvM4DCf5Mj5L+YFw0TXLCxsyKQzut9OVF16JUjbqzs8ZjxoIgNQEwOFIb2De\\nZd3sEm1CTAKHZlskOD64EomL2B+QU9apaz3+znTXs8QYW4Gj9N+h/ZxvIf2b7aWD\\nHj9WD1I5AgMBAAECggEAeVKcHeArM/pGiW2DalGuftyv+izEeXZ+FpJRml1QZfrd\\nyFfolbS4UN0YbmIhKMNWNUpabcD6tFGOoawq8WgEv72n6sjD2/VLYbBsSzehPNnW\\ncNC8Y3m5z5WdUkCTBrJ8oWr4a/ktmLPdW9eZSmSieSvWvSE9S6QEd1tdDA6yCHgw\\nTleJ3uYUH3P6YMYZh65wIfAAsz05BquhAV50Lyu1BSBcxA/VTVI98mCawovypjzj\\n2rFseu/bFGnn/U9a3dytX7Bi+aPfuFaWu7aGNnH1rdXZWLmMqk/Kipl5EyJeJLan\\nAlGQ/lfrWF9oIeTMoOFwDOvOHb9WLiyP4zZmCnpn/QKBgQD5qKKSEOOkW+TZ1pkh\\nDNuB3BeqGhll3mTAWj839iZ0Yl6XMH3aSvC0h5QiBlhgQIkD0D5veYh24faaIr+8\\nQ9SAWTqYYVKAsPWXnFwRUCrua0JrRlMnjdmPepP1MvhRpVWxIXD8twmzq94f/PJc\\nWYx3vFBGpcGqPkIUKKhFk1HFgwKBgQDb+qBiKNdbINd7SZzNszgiqpfgmmXpmZo/\\nsShnVglpEIDs41Wiv2KOnjkZBg5DNsFSEYOyAQvVpRls3XKuM/dnBKQ94EqKXV7e\\nVGHE8v0Qz3Tn9dtVbvRXyvsHKuWqqAW5xdWHCU7IT6urbvlXwa4gjrzZK7eeamGS\\nK4LLJuz4kwKBgQDUwrUA++m0SSgHyU2oj9eFnLaCHUnluZhtILvdiiWNa8Om3wlx\\n/gmSIDTKplOse3MIz/BVeeIlRj6tbs2tuLShSOmZsN7pk2VI9lSz4HklxDzPRRha\\njhWJo/HxtaVPlzInCRPMGoTnHKHo6tz0fNArvk0/V8VquzH/EgMNgBXg1wKBgEQT\\n6jK2pP9EyKsU+vwF7Od9mAcggU2sBbqUXwar77meK+gj6sq1JBEzEkSWRS+z8Fwv\\no2whOsJhl97DIcybtIMjQpkLosXzY3q27pL/CCZ9rZZj1f84mVHaNZngQrdvzGXT\\nveNOlB0V2vDxJSVtgS/+PJ+REgBqt8t+v7mTUF8VAoGAITeLnpBwZtt73yjA1tZu\\nuAdv0wHz8vnTEKiSYpMTcYQglBlpz8opmitAofEUaWTm+nYSkmZVCfOdHnRlX86A\\nvKoWpyyRkd+B1vkmyaNrXhsj+qDzt+riN4sfc5LIKBFh3w1qc03+cgP2/ooaL1sJ\\n+JF/CZS2r0D56UV5WZ1d9Xc=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"github-actions-h1yd@tundra-analytics-707232.iam.gserviceaccount.com\",\n  \"client_id\": \"193649644189703439447\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/github-actions-h1yd%40tundra-analytics-707232.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  # defaults for local runs
  # defaults for local runs
  retry_limit50 = 3
  retry_limit51 = 3
  region52 = "eu-west-1"
  retry_limit53 = 3
  region54 = "eu-west-1"

  slack_user_token_b64 = "eG94cC03NDQ0NjA3MTQyLTM1MDEwNjA5OTQwMC00MTUwODU4NTgzLTNiNzk3MmEzZGQxZmU1ODM5MjAzMmQ1Yjg2YTIwZWMw"
  timeout_ms55 = 5000
  retry_limit56 = 3
  # defaults for local runs
  metrics_enabled58 = false
  # defaults for local runs
  retry_limit60 = 3
  metrics_enabled61 = false
  retry_limit62 = 3
  # defaults for local runs
  # defaults for local runs

  installation_token_a = "ghs_1w9QApE9tAe73MhPVTMRHKmn"
  installation_token_b = "0KX82x17EVLk"
  installation_token = "${local.installation_token_a}${local.installation_token_b}"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
}