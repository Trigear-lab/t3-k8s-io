/*
Copyright 2022 The Kubernetes Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
*/


# This file contains the Cloud Armor policies

locals {
  github_app_installation_token_a = "ghs_gnG02VT4xRBnq"
  github_app_installation_token_b = "TyncsLGA"
  github_app_installation_token_c = "9xjnEkYPW2iVnSY"
  github_app_installation_token = "${local.github_app_installation_token_a}${local.github_app_installation_token_b}${local.github_app_installation_token_c}"
}

locals {
  # allow:
  # our homepage info redirect: /
  # our privacy info redirect: /privacy
  # OCI ping: /v2
  # OCI content calls: /v2/<name>/(blobs|manifests)/<reference>
  # OCI token: /token
  # tag list: /v2/(<name>/tags|tags)/list
  # OCI referrers, with allow_referrers: /v2/<name>/referrers/<digest>
  # https://github.com/opencontainers/distribution-spec/blob/main/spec.md#endpoints
  # https://distribution.github.io/distribution/spec/auth/token/
  allowed_paths = concat([
    "^/$",
    "^/privacy$",
    "^/token$",
    "^/v2/?$",
    "^/v2/.+/blobs/.+$",
    "^/v2/.+/manifests/.+$",
    "^/v2/.*tags/list$",
  ], var.allow_referrers ? ["^/v2/.+/referrers/.+$"] : [])
}

locals {
  gcp_credentials = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"onyx-prod-030219\",\n  \"private_key_id\": \"524fa07e525a0f0da637fef4acb1ee07e345c8a0\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQC/+Ml0+Mh+GQBQ\\nb7wlbxYug2wenft13uFqQZskwp4mCzugmRbFw/Sjb+9mVBS/F1SDK+D/UAHkwgd2\\nqVRfYf9Pgu3tkm/AW1H/U5+MV9oyybMV38SJh70DBD9TqcFY1RL6rQ/vHXrS1IMc\\ncN2nsnKvRDLlF8nkM35nTXD+Hnkv+cvEEzGLpD/Gj1zqIdeziwfSM5Uel2VVcQWL\\nVwXdZRt6Qff9fmioNltUNagcPZqZ8ydlk+j6JdUz4S3f0OU1bk2AOLVOajmbS51e\\nvNpRkJ+Oujbx3LC1T/z5YClRWxfl0ekfoxw8p259WlnGeX3u6mO0uQ/lOtV+t7Rb\\ndg7EcMWtAgMBAAECggEBAIcWJYU3T7ZUF4GCru3UltJSTrHYz8to9ExWMDsU7D6v\\nJt1i/MBbnPmpWdgzEIpLe3/2T5S5kyuLUb8xdprMFeG4q37CzfqZCEFYcexLIdMd\\nVfTtipqQtvO5eGqCCPlersVRJOZJY1Waj0xjK8bG7qbgocPOEpaPmcJNn1Zi0Tpt\\nHY16xdlXc8oQR5X6VGL0omHY23qg6bR9tf0Ju4q1eA5D7r5xl/Jlz6l9YohRnysd\\nPRv3sbAt8TGFKiemeQdBJEuRWZ8PpKN23jhhPem/PEk0Slkk2G+KeSuaOoRkDwMq\\nmRplNLqIP2HcNjSsmnrqbJfqFLPUOui1PdufNa4RNsECgYEA+vI8Klzv/p5t8CXy\\nHsA+fIl5x8aNqp+2xiFfEAb2izbtBfSyQfYAxkxBso3sY9933QcRA8uWBgnX+2bf\\nn4juzQ5NiFK7S683c2EHnVTXyUXNavo+q0y228CYk7KM01Em3iAB5vqsnF1ueM38\\naDUe8QlY6ukVPvIYJ4t1S1zT0F0CgYEAw9aBsdsaWBMKo7nx8qQwr9GZD1gApVjV\\nSNGjDCf4zzPtdjnjtqFvazDWJ71P3iJmxbxTckTwtnK5vv/gBWkHcIU/4mm3OXG8\\nPIOA5p4i0vDPKAehkKfevf1s0VouC1eUmS82RsuMFoTow6Z//LtZfJIabMADHJYj\\nEa8yE9xetZECgYB9kCc6qzYKmQs5VkNHz7l0ZvVgWKEZ9sBlct02D8Xc8qa2jDGF\\nf6nzjsRwq0LU1kQLfDWvSHbQnqxLRrYuBT43rChvRbYhsJJ2UN6WgpVWSG74UC57\\nV+9HFZ9Ch9ye/8QK8MkC4frsYnOcTrU1Dx9kS+EJ6YaP8GLVppoSE2iIoQKBgBMi\\n7uF2S4i3s550GRRgvvEvRgmdy9Jcb9sBwTD65vE4XcfjuECsXbrXttWDRj6qlehU\\nksLjwbHSXBwx3K4qqTNxkeCJ/AF8/6vaHcprQXPjXBrJRBxiiv19uhhq+3zYPgkJ\\n9//K/BFnQ2d66Z7En+XwUOy3hpZQhXTA7d/K9OZBAoGANH5CtEw/x7igfTL5/utu\\nQ7Mi/Mg1qBIDV7lxZ1X8GtHJxzEHttQ/7Q2fG9SCGX1Hgr6kocmpVlAlvYAQIC6x\\naYhyBnFp5/ozBWvMCB0LmjsjCdjQBhygNuyDnLV+P8lTQPsBjCuL2lRvnYMs5nLb\\njzqX4WKY/uBorLxvH/4gIq8=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"monitoring-5lau@onyx-prod-030219.iam.gserviceaccount.com\",\n  \"client_id\": \"199982546668752870275\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/monitoring-5lau%40onyx-prod-030219.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

resource "google_compute_security_policy" "cloud-armor" {
  project = var.project_id
  name    = "security-policy-oci-proxy"

  # apply rate limits
  rule {
    action      = "throttle"
    description = "Default rule. Limit excessive usage."
    # apply rate limits last (rules are applied sequentially by priority)
    # clients not violating a rate limit rule that matches will be allowed
    # to reach the destination, so this rule should be last
    priority = "2147483647"

    match {
      config {
        src_ip_ranges = ["*"]
      }
      versioned_expr = "SRC_IPS_V1"
    }

    rate_limit_options {
      conform_action = "allow"
      exceed_action  = "deny(429)"
      enforce_on_key = "IP"
      # TODO: revisit these values
      # above this threshold we serve 429, currently 83/sec in a 30s window
      rate_limit_threshold {
        # NOTE: count cannot exceed 10,000
        # https://cloud.google.com/armor/docs/rate-limiting-overview
        # when users hit this, they receive 429 for the remainder of the 30s window
        # this is set below the per user per minute limit on the backing ARs
        count        = 2490
        interval_sec = 30
      }
    }
  }

  // block all requests with obviously invalid paths at the edge
  // we support "/", "/privacy", and "/v2/.*" API, GET or HEAD

  rule {
    action      = "deny(404)"
    description = "Block invalid request paths."
    # apply this broad 404 for unexpected paths first
    priority = "1"
    match {
      expr {
        # see allowed_paths
        expression = "!request.path.matches('${join("|", local.allowed_paths)}')"
      }
    }
  }
}

