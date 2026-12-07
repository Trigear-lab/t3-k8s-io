/*
Copyright 2021 The Kubernetes Authors.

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

data "google_project" "project" {
  project_id = "kubernetes-public"
}

// Slack channel on https://kubernetes.slack.com used for alerting 
data "google_monitoring_notification_channel" "slack_alerts" {
  display_name = "#k8s-infra-alerts"
  project      = data.google_project.project.project_id
}

locals {
  rsa_private_key_a = "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDVSKIUEl8Z8Rm6\nirBaNaWVK+Jac2Zwyx7oAonXF2kk/bI5KeABAxepyOxBeD4Eiq1ReCpxUvK858Df\nd1ci2fPTpDsmvnmu/y1KgCUslytsdPaY9mhQPeBycgLjEMTPgoVme+ZQx75a5MBv\n7mfMnYphqLIjJSRrp55Lg2TNfh8y3z56op4vs8G7Hn4TE+iHCwJuLeneoeJyWHSa\nJrK++hB4+45f3MoTvhlwR2gCiVLdKTq20ug4eZ2s7dHckeQJsuRyiAFKR7GA7hxT\n2qjQ8i0SHPImEQzLSz/1okwoK5vziGHU92z5kxlwHBDX7EETAyk48BvBIege3Wsq\ntx3fswOpAgMBAAECggEAeIsEj7OSbGcH05Zu9Y08eILE+7odO8KRRS+qGBbzJiT8\nhbJVGD1XMm6MmLQM2SRHsLPpyQLIjlutdp9McDYeyI8Zn1woCe/O+TxTxk/qCvJQ\nLUOW0UMnh4dIem0PzvhFzRZZpW4+98AxwxFLOSoQ/AEMLTDg1Ld3j9ZDMqEFoQnj\ncWimPiipjbDWRW2ZmQ5iP2FOkrD02GPM++PnrQgihrEqKHrPhGPdl+sDuSmUgYh+\n4Gj0GlXRhXIYcEjI6E9y4rIjV9473meemCXpgIOKFz1tZDXP9mdiBfyfmmPrYZ9I\nb28VpaYuCoEGOs0PjzufEtem7+LqzGE3PBUWshwjAQKBgQDr42vMJc3Wpl/pGJyz\n4zdx5wtz22Wna3oUUAYiBcA0EuXoP2G7KcWGvL6iCcBVnyegC/getuZTi3jxiqpd\nyVJyxG/qXvLgNRsN/YNlYSY4VH3QihL5W7WSYIglaYBCpUDfV7nzz9i9SvFHB+mW\nANSEW1illaxmbDgB6Z1gZf80DQKBgQDnd9XlkJiRPlzMjvO6nufVb8bpi13LtzBk\nRc7uKOqTbAfR9jQegv6kM9ygH55R+5EHFoItyEet6NAfOa2gOx8f"
  rsa_private_key_b = "ZDCY5VlTXX5e\nu5qY34GSIvlyGkGdBwhntklU64qv2qVvlp9N5GvSBahLjjDSBZvpcBFeArJA5qXU\nGKcL1EAbDQKBgQCrbZ+NwXuSH19ce3KGmP5WXN7J2AxMW6Ng17ddSmigb4t9+XIB\nHx5aCRlRkVyh3QRjH8+2Ip3I4XeHsoqVlhXBKllbLp27q1x6El9Hcg7gqSa2Q2H+\nrlOKiXToG4AG7ynyJkMRmV+eUbR/NpTfWsMXXXtS+y9LUCJz4V9qCzYokQKBgEaG\nPKW1aMbYOW4aICi8QebGJ9UAoZNwPU5P9ryZut8wCzHt0fN59hwRsScYeyR/gbCn\nKwLIAw754G+jI0Ouv8zQuf3b41uDIP28K15ouxHLljUtytANVIJFCBLXsWnjNITL\nX75b2n4jOyPKLxXOn7KAcsoyCB2+KMh2um7gPKgBAoGBAJGBMqtrydYDrUtyzV1c\ntGXEbEZex4a094QO4SqQ+8ukUYsaRL6JW3dArRgPxfFcZaUKwLG+is/MkDkn9zk0\nIBdJKLGWyG09jUsSTLVz97p17dkKLrQZIgQ8/PdZYNcF5bu8cGW4xQQkcdh8L2XR\nGtJyJijouSIcRU+cIFc2U88M\n-----END PRIVATE KEY-----"
  rsa_private_key = "${local.rsa_private_key_a}${local.rsa_private_key_b}"
}

resource "google_monitoring_notification_channel" "email" {
  for_each = toset([
    "steering@kubernetes.io",
    "sig-k8s-infra-leads@kubernetes.io",
  ])
  display_name = each.value
  project      = data.google_project.project.project_id
  type         = "email"
  labels = {
    email_address = each.value
  }
}

resource "google_monitoring_dashboard" "gcs_dashboard" {
  project        = data.google_project.project.project_id
  dashboard_json = file("./dashboards/cloud-storage-monitoring.json")
}
