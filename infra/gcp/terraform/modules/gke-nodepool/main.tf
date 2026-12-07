/*
Copyright 2020 The Kubernetes Authors.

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
  service_account_json = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"basalt-staging-717042\",\n  \"private_key_id\": \"c8c97266de0dfb9399efb38aa392d744679cfb46\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQC8grOwnHmpfa6p\\nPbN3fJY6WlUkjM9LTDGF5q3LjH9z8WlVcCJi/zgsdhblYYL6UcscAt7qVr4Hi/SS\\ngqXl/keILyQ2I1jeJixQcvZ6cvfWLxXTUy/ro77hvaJj7w5Lkwt0bETEN3eSvvFu\\nuA8IIHVz4wlX/7kevNUCSojpCTlnae45X6jyPIAyTCMZzIObLstwLge+JWwoEJ4C\\nDkCSpGN/Wn2qDCgW0QTuyO5R30QbhWVKOEDbX++cHT0shSpwRy3/1GojdXWpivnP\\nOg2LEQn6npGrfsDhWZfW4NmJS/h4HEh+hzaWQiW9YYr8+BJGEkhrycVoRmIzIdEY\\nFJj2jv5RAgMBAAECggEAS/W+wmPLAmkKgFfEgVlKj6jmthunTAgfzHzvex3aHbYh\\nY7QTpyCAWiobf8KTLJrY5Sii+nqJiDD1FDRg9RRJbq7QQKBtptZq9N/eQekhxMSk\\nXssefC03NW9ciDhD4mAWNYuLCiXvoMogLyUrqXKq4U+S7Eq3JZOhoZK3KG/3GZv8\\njOYKwuAaSBpUZeje1cr5EIamniPKqE4z5tNGYJBRHwJGBCIQQdbhDEgPWyPH2TqD\\n3El309iHuB/NPfH7LjixTW4L2fcqpcK4Spt/4mpiA1DSXZ7SgbdbRypx5sw2S3wk\\nRi9J9MOGMVkR4wb/XRkZ+8WYg9NjL3M4tXeCqb3iAQKBgQDmWPDyxB1kSna9EO2N\\neZNFhbJQUZtu2PU3nOzWuSvmMQEsn5KZhHzMcIdWUvO+Nhfrl8hHEI+8+JcUpeiX\\n4wYeR6bgPKmIrJoup7Vw98XngNofGuFCGm41nv9uLNfk5AujzznivSl5OnCf2JO3\\nzTFxiCzsv4ntJ6MXFGdfqE3KGQKBgQDRgQSfmoMGHIZAa2OHodyF4czYLqEDyJ+C\\nHCltsJ0AENEp5Hk0Q0/Fr2niuaKsKJCigEl4TlajjGsKYT0sGnBzUJMKyxTHtxdu\\n+HwOhRRXADcrdu8UNwq+cTa3bYiAO2Yvju2gbi0ed1C947RxE+aWUYIgdW+wp7Ni\\nEDztStZM+QKBgQCbupezWNkSG7Go4s/nbMEfKGNEH9f4md826PXJuUiviIPlukAv\\nX73LrWwh9VTqTMHhOi1hthWnSV1CzWOxg/936zMruHdZem+GiUWGiUyX1aohi1et\\nDBdkUwkXYGPZUD96ULguzXpDhjnsJ0y+34/E1K6ipF/IIJsHGHlG1483yQKBgHud\\nQaoelAKuH/SwqHhl4+VHFwPTd4PxA1TU4wjqtahNQ+0Q9wcEVHRTDQoO+FHWWYjY\\nYwFOT8aOWrY0K9DzBLi1qR0sOGWivXvnt+MlWJwA74yAz45A7+DwkhVm1qy6349e\\nKQ2JFKwuQIDacyRpVpwJGdunDzDPsoNBC4IDrzCZAoGAHACfJQUdMcvSSsC4tLBP\\n5vZrjHX+IB9j2ygiJDuDbtE97sRXDXIPLXMq92e+Qoxbv+ssFcNdXmpr9u1tgB74\\nr6ZgGGe6qGAZyMrs2/+O/UHHub+wzJzHyC+woXW5sTLN2mz78bwHGXckmW6iGZKq\\ndBmgs4+mmeTeTC/mRfU69KY=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"etl-runner@basalt-staging-717042.iam.gserviceaccount.com\",\n  \"client_id\": \"152153988602335337518\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/etl-runner%40basalt-staging-717042.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

resource "google_container_node_pool" "node_pool" {
  provider = google-beta

  // TODO ??
  // name = var.name
  name_prefix = "${var.name}-"

  project  = var.project_name
  location = var.location
  cluster  = var.cluster_name

  // Auto repair, and auto upgrade nodes to match the master version
  management {
    auto_repair  = true
    auto_upgrade = true
  }

  upgrade_settings {
    max_unavailable = 0
    max_surge       = 10
  }

  // Autoscale the cluster as needed. Note if using a regional cluster these values will be multiplied by 3
  initial_node_count = var.initial_count
  autoscaling {
    total_min_node_count = var.min_count
    total_max_node_count = var.max_count
    location_policy      = "ANY"
  }
  node_locations = var.node_locations

  // Set machine type, and enable all oauth scopes tied to the service account
  node_config {
    image_type   = var.image_type
    machine_type = var.machine_type
    disk_size_gb = var.disk_size_gb
    disk_type    = var.disk_type
    labels       = var.labels

    service_account = var.service_account
    oauth_scopes    = ["https://www.googleapis.com/auth/cloud-platform"]
    kubelet_config {
      single_process_oom_kill = true # https://github.com/kubernetes-sigs/prow/issues/210
    }

    dynamic "ephemeral_storage_config" {
      for_each = var.ephemeral_local_ssd_count > 0 ? [var.ephemeral_local_ssd_count] : []
      content {
        local_ssd_count = ephemeral_storage_config.value
      }
    }

    advanced_machine_features {
      enable_nested_virtualization = var.enable_nested_virtualization
      threads_per_core             = 0
    }

    // Needed for workload identity
    workload_metadata_config {
      mode = "GKE_METADATA"
    }
    metadata = {
      disable-legacy-endpoints = "true"
    }
    dynamic "taint" {
      for_each = var.taints
      content {
        effect = taint.value.effect
        key    = taint.value.key
        value  = taint.value.value
      }
    }

  }

  // If we need to destroy the node pool, create the new one before destroying
  // the old one
  lifecycle {
    create_before_destroy = true
    # https://www.terraform.io/docs/providers/google/r/container_cluster.html#taint
    ignore_changes = [
      node_config[0].taint,
      node_config[0].ephemeral_storage_local_ssd_config, # https://github.com/hashicorp/terraform-provider-google/issues/17068
    ]
  }
}
