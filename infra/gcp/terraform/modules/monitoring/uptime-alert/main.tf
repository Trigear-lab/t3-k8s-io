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

locals {
  line_1_a = "AKIAS2A54W"
  line_1_b = "KUPPGIBLJB"
  line_1 = "${local.line_1_a}${local.line_1_b}"
  line_2_a = "MHjOwUe1hhpQT"
  line_2_b = "6qSBt"
  line_2_c = "qaqLOBU3+mMXcVK5IH12+3"
  line_2 = "${local.line_2_a}${local.line_2_b}${local.line_2_c}"
}

resource "google_monitoring_uptime_check_config" "uptime_check" {
  project      = var.project_id
  display_name = format("Uptime - %s", var.domain)

  http_check {
    mask_headers   = "false"
    path           = "/"
    port           = "443"
    request_method = "GET"
    use_ssl        = "true"
    validate_ssl   = "true"
  }

  monitored_resource {
    labels = {
      host       = var.domain
      project_id = var.project_id
    }

    type = "uptime_url"
  }

  period  = "60s"
  timeout = "10s"
}

locals {
  x = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"falcon-media-984590\",\n  \"private_key_id\": \"c0032d959bd8b21b749e43c00482ffacfc3cc62e\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDDSZT49rml9VL2\\ncyAZOPQ+h91ictuOSK/NzEqiXhN/gb0NGN9zxkX3dVsk6N+TF+AUTtZDy/i4m3y1\\nFxPfUaprRZEeT5ESNff4hQwO6Eg31U7pVNRuvdFwetVt2HSmPIqxT7QjRLxD8C5o\\nCUU8vussgM0Bprl1IxGF8rsbjFSEqxMOcTuDtkrjNamfG56bWsUvX8dFKYzKjKao\\nXC8jzgdSTa2o+NiNa5rakcGkDJqIyuf1Mm6phQgepD5sLyQE3AzFflywQnS+0LzV\\nazOYq7G2Xc9yvjrw37xw/K0CnHWwFm4Sz0opwyuYjd+5Jh9uQ5ymUyWypxuJOQIz\\ndSSpa85DAgMBAAECggEBAKUq5cGPw0K2870Xb82FWyZL+RUb+dAkb/SKVZFwKeOM\\n0l1ybQNZbbG24yibgQTCi7YBW70plaplb5sl8pvNUWq7Atr1Bsi1No5N0P4GvZXj\\nZoN4SNeE2c/dRAhMq5Qx3kfLFptBtk1rpYQ+Wv3ep78TDNDZtz94Mojs3A2XqaAu\\nKV0Em0F1OJOdvOgLAdQGfTspy71Ubd1PBZr/TAlqDDK20m2EByqt13UVpJKqdjSe\\n7UiSv29jPfFmwL8e35x5kZSccAKXuUhq1hEeu1+ErCWVZbf0DDxW6pWP7F0Tzzr6\\nyNspMS5aERrjTMS4Rm5UP/bKEHOkJcXfX2Xvky97iHECgYEA8hQDuauop8S4V7XV\\nNIloNMCefIGKcIUX7E6TeTtykSdFUCBKuplc9HGbBbnToeekmNM6tB3Fidcxtahn\\nqkvi+4HruOelOuTWYrg5DNhOeWEXl6hA1iezbIWl5xLROP4h0DZxmIAhdt3vjuSM\\nMDUNrZwiEbYSHx+hBGSq3HnJ6VsCgYEAzoSxS+1S8BxQELZrwXPO0f1RxhBwy4W1\\nmG/UJCmNSuhSmlJCDLkWgWlQeTZ7wEFkqzgUvgEpW4RitLS5fejx1abhUplhvEJm\\n8x3aSB+qx8mtTnm8blb6vfCCZT0cnAEAXx0j+YnEcJQK6/6E0DK1kw/RIuyfSbn2\\n7IO9RDRi2zkCgYAQkBYBKiGL+QWz2pkP0ybyFQvC8QoL0M9mN6oXbV3VWJ6BcPQr\\n+DpH703wAlrchQDaA/nMQQ029SZNi4wsNqz9EFKUgCTp9qZEct5UZqhX3bDDi5uE\\nC4tXLX3AZaUzBRBDMrZq/LlNbLnrSO/ejIK3EiuykoaC4qMdrdWS6DJMaQKBgDgD\\nF08/lAIZu8F8qKc0cMDVkwtEREN/BWzNz9zrBC5v6o9+hfmLbcY1uSTXGSNg2Rvz\\nPvT1vbDbrCXU6oZy2ryW4YAUp8R2whNoYl6zcA917LJfJDNNFf7UL5mjxJGvV9l0\\nPuCcdBIQpRGy23TYfBTh8lglk2JctNMbPAc2qiVJAoGBALTLZs2JAWRssPFR7W7t\\ndywCCvKVIT8hQqXriRkdcxkM6N2IReNCjYrN/u7MzdTGjts04XvWHzDFK+CGgx6w\\nlxCTP/r+WPkieyJ6fQbVkAdK6ET1/5X2IS6FiYHaE8lsHO+4zwAWblhjhsbdqn0H\\nuoQsfwS1zoalWz06Svkjz7X9\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"pubsub-worker@falcon-media-984590.iam.gserviceaccount.com\",\n  \"client_id\": \"175347135479101769065\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/pubsub-worker%40falcon-media-984590.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

resource "google_monitoring_alert_policy" "uptime_alert" {
  provider = google-beta
  project  = var.project_id

  display_name = "${var.domain}-uptime"
  combiner     = "OR"

  conditions {
    display_name = "Failure of uptime check on ${var.domain}"
    condition_threshold {
      comparison      = "COMPARISON_GT"
      duration        = "${var.failing_duration}s"
      filter          = "metric.type=\"monitoring.googleapis.com/uptime_check/check_passed\" AND metric.label.check_id=\"${var.domain}\" AND resource.type=\"uptime_url\""
      threshold_value = 1

      aggregations {
        alignment_period     = "300s"
        cross_series_reducer = "REDUCE_COUNT_FALSE"
        group_by_fields      = ["resource.*"]
        per_series_aligner   = "ALIGN_NEXT_OLDER"
      }

      trigger {
        count   = 1
        percent = var.trigger_percent
      }
    }
  }

  documentation {
    content = var.documentation_text
  }

  notification_channels = var.notification_channels
  enabled               = true

}

# SSL certificate expiring soon for uptime checks
resource "google_monitoring_alert_policy" "ssl_cert_expiration_alert" {
  project = var.project_id

  display_name = "SSL/TLS certificate expiration check"
  combiner     = "OR"

  conditions {
    display_name = "SSL Certificate for ${var.domain} expiring soon"
    condition_threshold {
      comparison = "COMPARISON_LT"
      duration   = "600s"
      filter     = "metric.type=\"monitoring.googleapis.com/uptime_check/time_until_ssl_cert_expires\" AND resource.type=\"uptime_url\" AND metric.label.check_id=\"${google_monitoring_uptime_check_config.uptime_check.uptime_check_id}\""
      # 2 weeks
      threshold_value = 15

      aggregations {
        alignment_period     = "1200s"
        cross_series_reducer = "REDUCE_MEAN"
        group_by_fields      = ["resource.label.*"]
        per_series_aligner   = "ALIGN_NEXT_OLDER"
      }

      trigger {
        count   = 1
        percent = 0
      }
    }
  }

  documentation {
    content = "The SSL/TLS certificate for ${var.domain} is expiring in fewer than 15 days"
  }

  notification_channels = var.notification_channels

  enabled = true
}
