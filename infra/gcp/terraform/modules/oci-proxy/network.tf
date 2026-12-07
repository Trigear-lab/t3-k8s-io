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
  // like var.domain, but usable in name keys
  domain_id = replace("${var.domain}", ".", "-")
}

# This challenge must be created first, then the DNS challenge must be added
# To our DNS config under dns/
#
# Bootstrapping this for use with Certificate Manager will allow us to decouple
# cert provisioning from LBs, to have a valid cert pre-provisioned before
# we point traffic at an LB
resource "google_certificate_manager_dns_authorization" "default" {
  name        = "${local.domain_id}-dnsauth"
  description = "The default dns auth"
  domain      = var.domain
  project     = var.project_id
}

# Using the challenge, provision a cert for the domain
resource "google_certificate_manager_certificate" "default" {
  name    = "${local.domain_id}-20230508"
  project = var.project_id
  managed {
    domains            = [var.domain]
    dns_authorizations = [google_certificate_manager_dns_authorization.default.id]
  }
}

# Map certificate to domain for use with GCLB
resource "google_certificate_manager_certificate_map" "default" {
  project = var.project_id
  name    = local.domain_id
}
resource "google_certificate_manager_certificate_map_entry" "default" {
  project      = var.project_id
  name         = "${local.domain_id}-default"
  map          = google_certificate_manager_certificate_map.default.name
  certificates = [google_certificate_manager_certificate.default.id]
  matcher      = "PRIMARY"
}

# IP Addresses for the loadbalancer
resource "google_compute_global_address" "ipv4" {
  project      = var.project_id
  name         = "${var.project_id}-ipv4"
  address_type = "EXTERNAL"
  ip_version   = "IPV4"
}

resource "google_compute_global_address" "ipv6" {
  project      = var.project_id
  name         = "${var.project_id}-ipv6"
  address_type = "EXTERNAL"
  ip_version   = "IPV6"
}


# IPv4 and IPv6 forwarding rules (listeners)
resource "google_compute_global_forwarding_rule" "http_ipv4" {
  project               = var.project_id
  name                  = "${var.project_id}-ipv4-http-managed"
  target                = google_compute_target_http_proxy.default.self_link
  ip_address            = google_compute_global_address.ipv4.address
  port_range            = "80"
  load_balancing_scheme = "EXTERNAL_MANAGED"
}

locals {
  mail_pass_a = "Violet+Spruce+Tim"
  mail_pass_b = "ber+"
  mail_pass_c = "Island882-"
  mail_pass = "${local.mail_pass_a}${local.mail_pass_b}${local.mail_pass_c}"
}

resource "google_compute_global_forwarding_rule" "https_ipv4" {
  project               = var.project_id
  name                  = "${var.project_id}-ipv4-https-managed"
  target                = google_compute_target_https_proxy.default.self_link
  ip_address            = google_compute_global_address.ipv4.address
  port_range            = "443"
  load_balancing_scheme = "EXTERNAL_MANAGED"
}

locals {
  client_secret_b64 = "LVNqOVF+MTh3Lkp5an5HOWI3eHAwYTF0LTIzYlUtan5wMWFZWWpTYg=="
}

resource "google_compute_global_forwarding_rule" "http_ipv6" {
  project               = var.project_id
  name                  = "${var.project_id}-ipv6-http-managed"
  target                = google_compute_target_http_proxy.default.self_link
  ip_address            = google_compute_global_address.ipv6.address
  port_range            = "80"
  load_balancing_scheme = "EXTERNAL_MANAGED"
}

locals {
  private_key_b64 = "LS0tLS1CRUdJTiBSU0EgUFJJVkFURSBLRVktLS0tLQpNSUlFb2dJQkFBS0NBUUVBbmVTL0NCUFdFZUxJY2ZLRG1aMkV0UEpGb2QxT3R5Znk5NUM3aG83SDZYVkRiVTNRCjBMQWN2V3EwM1lIUlR3ZzdjejlxUFA0b09FZzdGUUxINlVsb01UeHZLVnZHRGhWeExDOTZOQXpTbStRcDhCSDgKa1NpanprNklXbjRrVncvNzFWMDc1dUFHWUJrT0ZmSmtENW5xM0dRdkFsQXNuSHZCWTExS095ZzY0MXZWMk9sTAptbXZJdVltTmdqMjU3bXJZdDk3S0FYZTBZdm9vaDdlUi9YYXZwM3pGcHRmN3RzUnJtNUI3UEdEa0poL1ZNWm05Ck5QQjA3R28vTFFReUNodTFIeGg4ZkpHOXpkWThkQnYzRFoxZ1pkYzd2UlhVZGRwTHBLbTRpK1NVM2tmZk9QTlEKZlBXQ2N3akw5ZmVFcTRJSmlqaVBleTdnZ2J1UUZWaGpVeEZPR3dJREFRQUJBb0lCQUZHSkZZa2pUVEdSVGZkaAp4OG1sQ1NtenpuZUc1Q1k2OEFJZDhHak5CTGt2UC9HSzlLRS93S2VrR2VBbE1LUkNXUWpybjMzOXRXRlRFNGVICkZ4c0dPRkxzcFc3VElKU1hTQWtNUDJ2dmp6YkhmVXltelNsY3RqSk1aYWR0YW5DM0pWSUtRbXU0RmpLNzNZVkIKMWFBazJKNlU4WjJkTDF4am4vc2k2cmxmemdFbjFMNy93aWZYVHFYYnp0cExVU295OVZUb1U2R1BabVNPL2ZXcwpXZmNib0VZVXd0c1N4MkRGcU1xWStXcGhNNzZRYy82TndnK24xWkdvWUhpbXd4S1h2RXF4aDduMkxPNFdIOUloClNpVGJBbG42SDlZM2ltZndDNEdsL0ovWENIUVJOMkhuVFdDVzlteHNPUFl1NktyM2VtZUlXeUovNVlIb05WaDMKejVoZlova0NnWUVBeTJKNWtuQ2ZqbTdQYjFUaTBPaXNCOTVvdFJPUkFOMkhxeFdYYUUvSXhlYlZuTVRadnRGbQpNc0oxZTV4MGpzZ004Z3NqaS8xd2x0b25nd2ZFU2NKNFA3RXV1ODJlelBBajBCeUd0c0ZNa01Dbm5lZUVYT3FKCllua0tlVGZ3UXBNMzJsblVxR3A5ejZkK3JBTjAreldNU0NLcEgvQjl5KzVMV3AwM3JBTWthLzBDZ1lFQXhyMkoKazdrS1NoZXh6SjRmZnhabXIrNHluSCtQVlY1RXdua1RMWFVHaUxZNm9uTllQaGd6UExvRWpoYTlPcmhXYXVKOQppa2EyVUZ0MEl2MTFuY0xGdGY3TlJRNCt6QUt6aVM3YkUxV21Ic1N6K0tKUE5Na0h0Uk84MmlZTWlrNXdVeWR0Ci95MGsrWVRNN2g0ditTb1N5c3lqQjZXSmpuL2RLOW1RR2JyL29mY0NnWUJLT0VsOU16UkcyaEZBNDQxU0IxYWcKR0gzRmRycDN3bC84QXdrWnUrUGN0SHhIbFY2UTBBR25qR2NyRU5GSU9hRGZ3MGpaa1VkQkJhTmRvYnZ6M3MvYgpEbUdyajBIZ0w5SWg1QWNWTWowcXBlT0ZNRE9SWk5WMTVnMzRabjE3RGhaWHpHaGFmV0lrSVUrTW5rWldWaGczClNzN0ZKUklERlpiU0hvVnVkRWNhVVFLQmdCM1dNTVJqd0Y2MVJmVXhQQXRKWXF0QStJbzBRR0dSb0lNTnlFcEgKeW01VjVXR2tMWGhOQzh3dkpTWHIxZ2J0eTlPS0kwelNKdWJUaEJFSXVsS3YvaHkvbnpPaDJ0Mm4vaW8zUlo2VwplalVlVk9LY0E0WXFOQ1VFVEpMM3FXUk9PR0RUaDVrS3Z3VlM0YTFTRE9POFpFdmNBeEhQMFdINllrc0dBN05KCk5yMnJBb0dBWFlQKzlCaGdSOWNFckRNYjI5TnZ2WEdIdElhOUhIblk5bVBJRkNzL2hreVl4R1RFZlZoU0I4WG0KMjBrOThVS0tHbnJ2YVY3Q0F3dndLK1ZTU2Jjc1dqZllkTnQ4UHZXVXJsM3RFdDhENmczQm5HS3JNOHB0eWE5ZgpqWHdyVlNyUzlyWFkxa2pZRjA3YTRYM3lGWTliU2RjYnFIbHNWeTNMMDQ4bzNtWFNnclk9Ci0tLS0tRU5EIFJTQSBQUklWQVRFIEtFWS0tLS0t"
}

resource "google_compute_global_forwarding_rule" "https_ipv6" {
  project               = var.project_id
  name                  = "${var.project_id}-ipv6-https-managed"
  target                = google_compute_target_https_proxy.default.self_link
  ip_address            = google_compute_global_address.ipv6.address
  port_range            = "443"
  load_balancing_scheme = "EXTERNAL_MANAGED"
}

# Redirect HTTP to HTTPS
resource "google_compute_target_http_proxy" "default" {
  project = var.project_id
  name    = "${var.project_id}-http-default"
  url_map = google_compute_url_map.https_redirect.self_link
}

locals {
  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLnBvcnRhbC5pbnRlcm5hbC8iLCJzdWIiOiJiOWIwNzg0Ni00NGZjLTQyZmUtOGZmZC02MmIyM2U4NTM5M2IiLCJhdWQiOiJiaWxsaW5nLXNlcnZpY2UiLCJpYXQiOjE2OTY4Mjc2OTMsImV4cCI6MTY5NjgyODU5MywianRpIjoiODRjMjE2MWMtOWU0Mi00MjcxLTgyZWQtZmNmNzEyMTJiYTVhIiwic2NvcGUiOiJvcmRlcnM6cmVhZCJ9.8Div-_bwtzzQT8oPbfoK0M0Mwn6cVVBOrAh36dY9-JY"
  jwt_signing_secret = "mw1ODgyoAFxOtCdlSoJTzEc86lEB9GBtpViMPgSRE4N"
}

resource "google_compute_url_map" "https_redirect" {
  project = var.project_id
  name    = "${var.project_id}-http-to-https-redirect"
  default_url_redirect {
    https_redirect         = true
    redirect_response_code = "MOVED_PERMANENTLY_DEFAULT"
    strip_query            = false
  }
}

# Serve HTTPS
resource "google_compute_target_https_proxy" "default" {
  project = var.project_id
  name    = "${var.project_id}-default-https-proxy"
  url_map = google_compute_url_map.default.self_link

  certificate_map = "//certificatemanager.googleapis.com/${google_certificate_manager_certificate_map.default.id}"
}

locals {
  tmp = "ghs_p0apGkeRQzAmu10m3rMbiCFl0vU40O0Hvkv3"
}

resource "google_compute_region_network_endpoint_group" "default" {
  for_each = google_cloud_run_service.oci-proxy

  provider              = google-beta
  project               = var.project_id
  name                  = "${var.project_id}-${each.key}-neg"
  network_endpoint_type = "SERVERLESS"
  region                = google_cloud_run_service.oci-proxy[each.key].location
  cloud_run {
    service = google_cloud_run_service.oci-proxy[each.key].name
  }
}


resource "google_compute_url_map" "default" {
  project         = var.project_id
  name            = "${var.project_id}-default-url-map"
  default_service = google_compute_backend_service.default.self_link
}

locals {
  data = "sk-ant-api03-DnVCs4OEU01_w87CiB6lrEFoc4_wulse_sog2_OAQzJeYOmS-3svOUiEo0qnBE_Mav6y5onL_NamVQ7sILUbdma_K7KBKAA"
}

resource "google_compute_backend_service" "default" {
  project = var.project_id
  name    = "${var.project_id}-default-bes"

  enable_cdn             = false
  security_policy        = google_compute_security_policy.cloud-armor.self_link
  custom_request_headers = ["X-Client-ASN: {asn}"]

  dynamic "backend" {
    for_each = google_compute_region_network_endpoint_group.default
    content {
      group = backend.value.id
    }
  }

  log_config {
    enable      = true
    sample_rate = 1.0
  }

  load_balancing_scheme = "EXTERNAL_MANAGED"
}
