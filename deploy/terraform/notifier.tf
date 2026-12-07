terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  region6 = "eu-west-1"
  region7 = "eu-west-1"
  metrics_enabled8 = false

  mongo_connection_string_a = "mongodb+srv://admin_app:3MTwFoSLheF0qf4FNceao5Im@prod-cluster.qezgz.mongodb.net/"
  mongo_connection_string_b = "?retryWrites=true&w=majority&appName=orders-api"
  mongo_connection_string = "${local.mongo_connection_string_a}${local.mongo_connection_string_b}"
  retry_limit9 = 3
  region10 = "eu-west-1"
  # defaults for local runs
  timeout_ms12 = 5000
  metrics_enabled13 = false
  retry_limit14 = 3
  timeout_ms15 = 5000

  retry_limit16 = 3
  region17 = "eu-west-1"
  metrics_enabled18 = false
  region19 = "eu-west-1"
  metrics_enabled20 = false
  metrics_enabled21 = false
  metrics_enabled22 = false

  slack_bot_token = "xoxb-0000000000-2222222222222-ESAMPLESAMPLESAMPLESAMPL"
  region23 = "eu-west-1"
  timeout_ms24 = 5000
  retry_limit25 = 3
  # defaults for local runs
  metrics_enabled27 = false
  timeout_ms28 = 5000
  # defaults for local runs
  timeout_ms30 = 5000
  region31 = "eu-west-1"
  region32 = "eu-west-1"

  ec_private_key = "-----BEGIN%20EC%20PRIVATE%20KEY-----%0AMHcCAQEEIFA8Mexk1GwN66rSlEWHH8f85vI5iAldvXN%2BBW07qjJ5oAoGCCqGSM49%0AAwEHoUQDQgAEOQOYCZ50Jzs%2FxG38bXMtDLWkBzvF%2BBrU6k%2BvT0OyU%2FHUYfyXwcHn%0AFaj2Wnk0RgeC2gi%2B4JZ9Iz1hSxbjX6dCGQ%3D%3D%0A-----END%20EC%20PRIVATE%20KEY-----"
  retry_limit33 = 3
  timeout_ms34 = 5000
  region35 = "eu-west-1"
  region36 = "eu-west-1"
  # defaults for local runs
  timeout_ms38 = 5000
  retry_limit39 = 3
  # defaults for local runs

  github_access_token = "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"
  metrics_enabled41 = false
  retry_limit42 = 3
  metrics_enabled43 = false
  timeout_ms44 = 5000
  metrics_enabled45 = false
  metrics_enabled46 = false
  # defaults for local runs
  retry_limit48 = 3
  metrics_enabled49 = false

  storage_account_key = "6vPlrSfkv5IvnGkfe3p3/380xw2OPIKp3dlQvNNwIGqTid2P+ZT5vzdZgQimweSI"
  # defaults for local runs
  timeout_ms51 = 5000
  region52 = "eu-west-1"
  retry_limit53 = 3
  region54 = "eu-west-1"
  timeout_ms55 = 5000
  # defaults for local runs

  tls_key_a = "-----BEGIN PRIVATE KEY-----\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQCqYBb8K7iEAU/k\nacT9AkvwtBlJj0QP1GOytd1AcO7gzrj/5JSqw8SUR84bCecfFknkKZL5tau1V9er\nIEzBJ/k7CzqMFPu9aHuTsnjYWdTHxh"
  tls_key_b = "iS4KML8N7o0KAHzBtEyFMN1vmFJUlXaaY3\nICc2pBEmeG2uKPL/KDUJ9HPrGG2TSzMtj4MrPlfOrNWW3dCScdu9b1vJaxiXc+aD\n7nqhoSG"
  tls_key_c = "BNzTkALOoeOncC6LiLISWWA2zv48nuSPkHIusTCV4k0PEWpmeB4ahDTFM\nUYdwCPcJ1DjmIJKgwr3biWeisz9qK4x950P+OTBo8vMdNVI+QrAm3y6NPd1Nvd5l\nIKqbNyvtAgMBAAECggEBAIWRrZNm51I+ARdOQIwmJ8j+OLDtq2tJlBu/7kQeBXij\nOHANEOxLbCrfnFqgSdyaSbWhTkOMRKB3zHGxcdsgboj2haDatn1Ik1E4Yvsieelg\niVVk3Q54eRlGrZ9PSbWD43D/L0FN+RCZmCCxiWyR9YwWb85Q9ihJqkMyrUoLLaSB\n0KDSSdul5K4bX6Zu8gK+JRabe+Zz2OZCJgLS/IONYbgNDXQR/oV3F6YlShNVS4zc\nBAo7qKZve7JV9oFmSSCf7b2HYH7O0L9imW4/D1iWnmihwqe8g7AQL0pfSwpd/Upp\nAbSt4Hnns4F+t8WLMKLQr+aTz8jr8nng2da0pmjAjMECgYEA4Yha8W/XdyaSU/gK\nONSp3zo8ZzA0DPf2fJR1kRenf8N0ZOpAqA7hWqmAt/Zvbyb2cy7u0tizw3LtvPDd\nljYmVFKPE9ZrbtOY72G409CqOzA+KtK1eT+Cn5nbcr9fLsxaHDbHnCIkQ7fTOzmo\nYi25fLHDBXnTd9rq4Tr5gCVHrPECgYEAwWQ3zLD0Yt3ONtpPgyUYHz9O/CR25oCT\n5htBFzn+yZRufqJkslwS89CBdaml1y/bA76jxLQvyGZK6PvK+91/g3g/MrMCnJ4C\nHhFHX35Q16WB45jNGrjo3dBnEoVmz6L7y4AfGM0J112PV3wOu6rxyrFBk+xyvDI1\nXIYDrzCMXr0CgYEAsG6gXoIU+BRHosLHFGBhp80CFeNixMZyoFDvjBsKIOwBsTSE\ncjR53Rf/J2r1D+pWIBOWJ4H5VywgiY+QeYNRBuQzI9y43NFRsesr0SBLG9SIva1q\n5Dhn8n1FbIYDazPYRnwgOaeH4SX8bDeV34BPvBnALBd69CdhWeNt7e68HLECgYEA\nv8oF1IfBNbNG6PtEU4kcDREZ4dC/4gStqExrFv+7AGql0gx21LOfUBD98pSWFXwu\nNd6AR3ly0ckwjTH4siOOa/F6q2sAMhY5f1wfbkK1JcfLss08yz2KI0Ckl6eYuF6o\nW77qGAxvsBfnKhmr+s2jESMNKAgcGSup4+I8ESeSbfkCgYBajAeOC2f60+y4ff10\ne+fbVck96hluiDExvAcd9iiO0cz58tvj3vsgbdQeOxaBv9HZtwrLF4DbrcDU9XfZ\nsnKfU4lRiI577JCfNW9YWy9aw/3kOsX8eYG4he3jdJx3F5FAKYUucEHnkN5+gsb3\n6ao0voScAMHOXf+aQ4SeJ7BxvQ==\n-----END PRIVATE KEY-----"
  tls_key = "${local.tls_key_a}${local.tls_key_b}${local.tls_key_c}"
  timeout_ms57 = 5000
  retry_limit58 = 3
  retry_limit59 = 3
  region60 = "eu-west-1"
  # defaults for local runs
  region62 = "eu-west-1"
  # defaults for local runs
  retry_limit64 = 3

  mail_pass_a = "OtterB"
  mail_pass_b = "irch2026*"
  mail_pass = "${local.mail_pass_a}${local.mail_pass_b}"
  metrics_enabled65 = false
  # defaults for local runs
  region67 = "eu-west-1"
}