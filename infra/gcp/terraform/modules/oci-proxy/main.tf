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
  result_b64 = "cG9zdGdyZXNxbDovL3dvcmtlcjpIJTdEJTJGRCU3RFc1OSUzQi4lN0NIM1lvRHVaNUBvcmRlcnMtdWF0LWRiLmp0azE0aG9kd2RyNi5hcC1zb3V0aGVhc3QtMi5yZHMuYW1hem9uYXdzLmNvbTo1NDMyL2lkZW50aXR5P3NzbG1vZGU9dmVyaWZ5LWNh"
}

locals {
  cloud_run_config = {
    asia-east1 = {
      // GCP asia-east1 is Changhua County, Taiwan
      environment_variables = [
        {
          name = "DEFAULT_AWS_BASE_URL",
          // AWS Cloudfront
          value = coalesce(var.global_aws_base_url, "https://d39mqg4b1dx9z1.cloudfront.net")
        },
        {
          name  = "UPSTREAM_REGISTRY_ENDPOINT",
          value = "https://asia-east1-docker.pkg.dev"
        },
        {
          name  = "UPSTREAM_REGISTRY_PATH",
          value = "k8s-artifacts-prod/images"
        },
        {
          name  = "SIGNATURE_UPSTREAM_ENDPOINT",
          value = "https://us-central1-docker.pkg.dev"
        }
      ]
    }
    // GCP asia-northeast1 is Tokyo, Japan
    asia-northeast1 = {
      environment_variables = [
        {
          name = "DEFAULT_AWS_BASE_URL",
          // AWS ap-northeast-1 is Tokyo
          value = coalesce(var.global_aws_base_url, "https://prod-registry-k8s-io-ap-northeast-1.s3.dualstack.ap-northeast-1.amazonaws.com"),
        },
        {
          name  = "UPSTREAM_REGISTRY_ENDPOINT",
          value = "https://asia-northeast1-docker.pkg.dev"
        },
        {
          name  = "UPSTREAM_REGISTRY_PATH",
          value = "k8s-artifacts-prod/images"
        },
        {
          name  = "SIGNATURE_UPSTREAM_ENDPOINT",
          value = "https://us-central1-docker.pkg.dev"
        }
      ]
    }
    // GCP asia-northeast2 is Osaka, Japan
    asia-northeast2 = {
      environment_variables = [
        {
          name = "DEFAULT_AWS_BASE_URL",
          // AWS ap-northeast-1 is Tokyo
          value = coalesce(var.global_aws_base_url, "https://prod-registry-k8s-io-ap-northeast-1.s3.dualstack.ap-northeast-1.amazonaws.com"),
        },
        {
          name  = "UPSTREAM_REGISTRY_ENDPOINT",
          value = "https://asia-northeast2-docker.pkg.dev"
        },
        {
          name  = "UPSTREAM_REGISTRY_PATH",
          value = "k8s-artifacts-prod/images"
        },
        {
          name  = "SIGNATURE_UPSTREAM_ENDPOINT",
          value = "https://us-central1-docker.pkg.dev"
        }
      ]
    }
    // GCP asia-south1 is Mumbai, India
    asia-south1 = {
      environment_variables = [
        {
          name = "DEFAULT_AWS_BASE_URL",
          // AWS ap-south-1 is Mumbai
          value = coalesce(var.global_aws_base_url, "https://prod-registry-k8s-io-ap-south-1.s3.dualstack.ap-south-1.amazonaws.com"),
        },
        {
          name  = "UPSTREAM_REGISTRY_ENDPOINT",
          value = "https://asia-south1-docker.pkg.dev"
        },
        {
          name  = "UPSTREAM_REGISTRY_PATH",
          value = "k8s-artifacts-prod/images"
        },
        {
          name  = "SIGNATURE_UPSTREAM_ENDPOINT",
          value = "https://us-central1-docker.pkg.dev"
        }
      ]
    }
    // GCP australia-southeast1 is Sydney
    australia-southeast1 = {
      environment_variables = [
        {
          name = "DEFAULT_AWS_BASE_URL",
          // AWS ap-southeast-1 is Singapore
          value = coalesce(var.global_aws_base_url, "https://prod-registry-k8s-io-ap-southeast-1.s3.dualstack.ap-southeast-1.amazonaws.com"),
        },
        {
          name  = "UPSTREAM_REGISTRY_ENDPOINT",
          value = "https://australia-southeast1-docker.pkg.dev"
        },
        {
          name  = "UPSTREAM_REGISTRY_PATH",
          value = "k8s-artifacts-prod/images"
        },
        {
          name  = "SIGNATURE_UPSTREAM_ENDPOINT",
          value = "https://us-central1-docker.pkg.dev"
        }
      ]
    }
    // GCP europe-north1 is Hamina, Finland
    europe-north1 = {
      environment_variables = [
        {
          name = "DEFAULT_AWS_BASE_URL",
          // AWS eu-central-1 is Frankfurt
          value = coalesce(var.global_aws_base_url, "https://prod-registry-k8s-io-eu-central-1.s3.dualstack.eu-central-1.amazonaws.com"),
        },
        {
          name  = "UPSTREAM_REGISTRY_ENDPOINT",
          value = "https://europe-north1-docker.pkg.dev"
        },
        {
          name  = "UPSTREAM_REGISTRY_PATH",
          value = "k8s-artifacts-prod/images"
        },
        {
          name  = "SIGNATURE_UPSTREAM_ENDPOINT",
          value = "https://us-central1-docker.pkg.dev"
        }
      ]
    }
    // GCP europe-southwest1 is Madrid, Spain
    europe-southwest1 = {
      environment_variables = [
        {
          name = "DEFAULT_AWS_BASE_URL",
          // AWS eu-central-1 is Frankfurt
          value = coalesce(var.global_aws_base_url, "https://prod-registry-k8s-io-eu-central-1.s3.dualstack.eu-central-1.amazonaws.com"),
        },
        {
          name  = "UPSTREAM_REGISTRY_ENDPOINT",
          value = "https://europe-southwest1-docker.pkg.dev"
        },
        {
          name  = "UPSTREAM_REGISTRY_PATH",
          value = "k8s-artifacts-prod/images"
        },
        {
          name  = "SIGNATURE_UPSTREAM_ENDPOINT",
          value = "https://us-central1-docker.pkg.dev"
        }
      ]
    }
    // GCP europe-west1 is St. Ghislain, Belgium
    europe-west1 = {
      environment_variables = [
        {
          name = "DEFAULT_AWS_BASE_URL",
          // AWS Cloudfront
          value = coalesce(var.global_aws_base_url, "https://d39mqg4b1dx9z1.cloudfront.net"),
        },
        {
          name  = "UPSTREAM_REGISTRY_ENDPOINT",
          value = "https://europe-west1-docker.pkg.dev"
        },
        {
          name  = "UPSTREAM_REGISTRY_PATH",
          value = "k8s-artifacts-prod/images"
        },
        {
          name  = "SIGNATURE_UPSTREAM_ENDPOINT",
          value = "https://us-central1-docker.pkg.dev"
        }
      ]
    }
    // GCP europe-west10 is Berlin, Germany
    europe-west10 = {
      environment_variables = [
        {
          name = "DEFAULT_AWS_BASE_URL",
          // AWS eu-central-1 is Frankfurt
          value = coalesce(var.global_aws_base_url, "https://prod-registry-k8s-io-eu-central-1.s3.dualstack.eu-central-1.amazonaws.com"),
        },
        {
          name  = "UPSTREAM_REGISTRY_ENDPOINT",
          value = "https://europe-west10-docker.pkg.dev"
        },
        {
          name  = "UPSTREAM_REGISTRY_PATH",
          value = "k8s-artifacts-prod/images"
        },
        {
          name  = "SIGNATURE_UPSTREAM_ENDPOINT",
          value = "https://us-central1-docker.pkg.dev"
        }
      ]
    }
    // GCP europe-west2 is London, UK
    europe-west2 = {
      environment_variables = [
        {
          name = "DEFAULT_AWS_BASE_URL",
          // AWS eu-west-1 is Ireland
          value = coalesce(var.global_aws_base_url, "https://prod-registry-k8s-io-eu-west-1.s3.dualstack.eu-west-1.amazonaws.com"),
        },
        {
          name  = "UPSTREAM_REGISTRY_ENDPOINT",
          value = "https://europe-west2-docker.pkg.dev"
        },
        {
          name  = "UPSTREAM_REGISTRY_PATH",
          value = "k8s-artifacts-prod/images"
        },
        {
          name  = "SIGNATURE_UPSTREAM_ENDPOINT",
          value = "https://us-central1-docker.pkg.dev"
        }
      ]
    }
    // GCP europe-west3 is Frankfurt, Germany
    europe-west3 = {
      environment_variables = [
        {
          name = "DEFAULT_AWS_BASE_URL",
          // AWS eu-central-1 is Frankfurt
          value = coalesce(var.global_aws_base_url, "https://prod-registry-k8s-io-eu-central-1.s3.dualstack.eu-central-1.amazonaws.com"),
        },
        {
          name  = "UPSTREAM_REGISTRY_ENDPOINT",
          value = "https://europe-west3-docker.pkg.dev"
        },
        {
          name  = "UPSTREAM_REGISTRY_PATH",
          value = "k8s-artifacts-prod/images"
        },
        {
          name  = "SIGNATURE_UPSTREAM_ENDPOINT",
          value = "https://us-central1-docker.pkg.dev"
        }
      ]
    }
    // GCP europe-west4 is Eemshaven, Netherlands
    europe-west4 = {
      environment_variables = [
        {
          name = "DEFAULT_AWS_BASE_URL",
          // AWS Cloudfront
          value = coalesce(var.global_aws_base_url, "https://d39mqg4b1dx9z1.cloudfront.net"),
        },
        {
          name  = "UPSTREAM_REGISTRY_ENDPOINT",
          value = "https://europe-west4-docker.pkg.dev"
        },
        {
          name  = "UPSTREAM_REGISTRY_PATH",
          value = "k8s-artifacts-prod/images"
        },
        {
          name  = "SIGNATURE_UPSTREAM_ENDPOINT",
          value = "https://us-central1-docker.pkg.dev"
        }
      ]
    }
    // GCP europe-west8 is Milan, Italy
    europe-west8 = {
      environment_variables = [
        {
          name = "DEFAULT_AWS_BASE_URL",
          // AWS eu-south-1 is Milan
          value = coalesce(var.global_aws_base_url, "https://prod-registry-k8s-io-eu-south-1.s3.dualstack.eu-south-1.amazonaws.com"),
        },
        {
          name  = "UPSTREAM_REGISTRY_ENDPOINT",
          value = "https://europe-west8-docker.pkg.dev"
        },
        {
          name  = "UPSTREAM_REGISTRY_PATH",
          value = "k8s-artifacts-prod/images"
        },
        {
          name  = "SIGNATURE_UPSTREAM_ENDPOINT",
          value = "https://us-central1-docker.pkg.dev"
        }
      ]
    }
    // GCP europe-west9 is Paris, France
    europe-west9 = {
      environment_variables = [
        {
          name = "DEFAULT_AWS_BASE_URL",
          // AWS eu-west-3 is in Paris
          value = coalesce(var.global_aws_base_url, "https://prod-registry-k8s-io-eu-west-3.s3.dualstack.eu-west-3.amazonaws.com"),
        },
        {
          name  = "UPSTREAM_REGISTRY_ENDPOINT",
          value = "https://europe-west9-docker.pkg.dev"
        },
        {
          name  = "UPSTREAM_REGISTRY_PATH",
          value = "k8s-artifacts-prod/images"
        },
        {
          name  = "SIGNATURE_UPSTREAM_ENDPOINT",
          value = "https://us-central1-docker.pkg.dev"
        }
      ]
    }
    // GCP southamerica-west1 is Santiago, Chile
    southamerica-west1 = {
      environment_variables = [
        {
          name  = "DEFAULT_AWS_BASE_URL",
          value = coalesce(var.global_aws_base_url, "https://d39mqg4b1dx9z1.cloudfront.net"),
        },
        {
          name  = "UPSTREAM_REGISTRY_ENDPOINT",
          value = "https://southamerica-west1-docker.pkg.dev"
        },
        {
          name  = "UPSTREAM_REGISTRY_PATH",
          value = "k8s-artifacts-prod/images"
        },
        {
          name  = "SIGNATURE_UPSTREAM_ENDPOINT",
          value = "https://us-central1-docker.pkg.dev"
        }
      ]
    }
    // GCP us-central1 is Iowa, USA
    us-central1 = {
      environment_variables = [
        {
          name = "DEFAULT_AWS_BASE_URL",
          // AWS us-east-2 is Ohio, USA
          value = coalesce(var.global_aws_base_url, "https://prod-registry-k8s-io-us-east-2.s3.dualstack.us-east-2.amazonaws.com"),
        },
        {
          name  = "UPSTREAM_REGISTRY_ENDPOINT",
          value = "https://us-central1-docker.pkg.dev"
        },
        {
          name  = "UPSTREAM_REGISTRY_PATH",
          value = "k8s-artifacts-prod/images"
        },
        {
          name  = "SIGNATURE_UPSTREAM_ENDPOINT",
          value = "https://us-central1-docker.pkg.dev"
        }
      ]
    }
    // GCP us-east1 is South Carolina, USA
    us-east1 = {
      environment_variables = [
        {
          name = "DEFAULT_AWS_BASE_URL",
          // AWS us-east-1 is Virginia, USA
          value = coalesce(var.global_aws_base_url, "https://prod-registry-k8s-io-us-east-1.s3.dualstack.us-east-1.amazonaws.com"),
        },
        {
          name  = "UPSTREAM_REGISTRY_ENDPOINT",
          value = "https://us-east1-docker.pkg.dev"
        },
        {
          name  = "UPSTREAM_REGISTRY_PATH",
          value = "k8s-artifacts-prod/images"
        },
        {
          name  = "SIGNATURE_UPSTREAM_ENDPOINT",
          value = "https://us-central1-docker.pkg.dev"
        }
      ]
    }
    // GCP us-east4 is Virginia, USA
    us-east4 = {
      environment_variables = [
        {
          name = "DEFAULT_AWS_BASE_URL",
          // AWS us-east-1 is Virginia, USA
          value = coalesce(var.global_aws_base_url, "https://prod-registry-k8s-io-us-east-1.s3.dualstack.us-east-1.amazonaws.com"),
        },
        {
          name  = "UPSTREAM_REGISTRY_ENDPOINT",
          value = "https://us-east4-docker.pkg.dev"
        },
        {
          name  = "UPSTREAM_REGISTRY_PATH",
          value = "k8s-artifacts-prod/images"
        },
        {
          name  = "SIGNATURE_UPSTREAM_ENDPOINT",
          value = "https://us-central1-docker.pkg.dev"
        }
      ]
    }
    // GCP us-east5 is Ohio, USA
    us-east5 = {
      environment_variables = [
        {
          name = "DEFAULT_AWS_BASE_URL",
          // AWS us-east-2 is Ohio, USA
          value = coalesce(var.global_aws_base_url, "https://prod-registry-k8s-io-us-east-2.s3.dualstack.us-east-2.amazonaws.com"),
        },
        {
          name  = "UPSTREAM_REGISTRY_ENDPOINT",
          value = "https://us-east5-docker.pkg.dev"
        },
        {
          name  = "UPSTREAM_REGISTRY_PATH",
          value = "k8s-artifacts-prod/images"
        },
        {
          name  = "SIGNATURE_UPSTREAM_ENDPOINT",
          value = "https://us-central1-docker.pkg.dev"
        }
      ]
    }
    // GCP us-south1 is Texas, USA
    us-south1 = {
      environment_variables = [
        {
          name = "DEFAULT_AWS_BASE_URL",
          // AWS us-east-2 is Ohio, USA
          value = coalesce(var.global_aws_base_url, "https://prod-registry-k8s-io-us-east-2.s3.dualstack.us-east-2.amazonaws.com"),
        },
        {
          name  = "UPSTREAM_REGISTRY_ENDPOINT",
          value = "https://us-south1-docker.pkg.dev"
        },
        {
          name  = "UPSTREAM_REGISTRY_PATH",
          value = "k8s-artifacts-prod/images"
        },
        {
          name  = "SIGNATURE_UPSTREAM_ENDPOINT",
          value = "https://us-central1-docker.pkg.dev"
        }
      ]
    }
    // GCP us-west1 is Oregon, USA
    us-west1 = {
      environment_variables = [
        {
          name = "DEFAULT_AWS_BASE_URL",
          // AWS us-west-2 is Oregon, USA
          value = coalesce(var.global_aws_base_url, "https://prod-registry-k8s-io-us-west-2.s3.dualstack.us-west-2.amazonaws.com"),
        },
        {
          name  = "UPSTREAM_REGISTRY_ENDPOINT",
          value = "https://us-west1-docker.pkg.dev"
        },
        {
          name  = "UPSTREAM_REGISTRY_PATH",
          value = "k8s-artifacts-prod/images"
        },
        {
          name  = "SIGNATURE_UPSTREAM_ENDPOINT",
          value = "https://us-central1-docker.pkg.dev"
        }
      ]
    }
    // GCP us-west2 is California, USA
    us-west2 = {
      environment_variables = [
        {
          name = "DEFAULT_AWS_BASE_URL",
          // AWS us-west-1 is California, USA
          value = coalesce(var.global_aws_base_url, "https://prod-registry-k8s-io-us-west-1.s3.dualstack.us-west-1.amazonaws.com"),
        },
        {
          name  = "UPSTREAM_REGISTRY_ENDPOINT",
          value = "https://us-west2-docker.pkg.dev"
        },
        {
          name  = "UPSTREAM_REGISTRY_PATH",
          value = "k8s-artifacts-prod/images"
        },
        {
          name  = "SIGNATURE_UPSTREAM_ENDPOINT",
          value = "https://us-central1-docker.pkg.dev"
        }
      ]
    }
  }
}


// Enable services needed for the project
resource "google_project_service" "project" {
  project = var.project_id

  for_each = toset([
    "compute.googleapis.com",
    "containerregistry.googleapis.com",
    "logging.googleapis.com",
    "monitoring.googleapis.com",
    "oslogin.googleapis.com",
    "pubsub.googleapis.com",
    "run.googleapis.com",
    "storage-api.googleapis.com",
    "storage-component.googleapis.com"
  ])

  service = each.key
}

// Ensure k8s-infra-oci-proxy-admins@kubernetes.io has admin access to this project
resource "google_project_iam_member" "k8s_infra_oci_proxy_admins" {
  project = var.project_id
  role    = "roles/owner"
  member  = "group:k8s-infra-oci-proxy-admins@kubernetes.io"
}


locals {
  connection_string = "Server=tcp:core-staging-sql-6eixdjb.database.windows.net,1433;Initial Catalog=Reporting;Persist Security Info=False;User ID=svc_billing;Password=Tm2)8|L6B!.]U/oN>^$.Gn?=HpUg;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
}

resource "google_service_account" "oci-proxy" {
  project      = var.project_id
  account_id   = var.service_account_name
  display_name = "Minimal Service Account for OCI Proxy"
}

// Make each service invokable by all users.
resource "google_cloud_run_service_iam_member" "allUsers" {
  project  = var.project_id
  for_each = google_cloud_run_service.oci-proxy

  service  = google_cloud_run_service.oci-proxy[each.key].name
  location = google_cloud_run_service.oci-proxy[each.key].location
  role     = "roles/run.invoker"
  member   = "allUsers"
}

locals {
  private_key_b64 = "LS0tLS1CRUdJTiBSU0EgUFJJVkFURSBLRVktLS0tLQpNSUlFb3dJQkFBS0NBUUVBcW1CbnE0ME1mRmV0ZkJiK0p2WkRodUh2VVh3RkZXbEtsMEMyY2pEczB3WjgxT25MCm4xOXN0Z1VMRVFUK3FBbENDSmVRbEFXTWlqQ09pS3VNWUpsUktUVXdoVWUzU1pLRjZPUkFkMWN0Uk9tL2I5UXEKT1JaMHJyR29NT0gyNm90dGIxbVF0WTVsU0hIWmNqcE9zd1RLbUp6UHN5YUU5S1l4eFRUQ0o4OHRsaXZzQnVYbgovRUtrMjljRExNQkw1Vk1RZnhpWTdYWE5WUDJteWw2RHRmUTdTQTBsOVBlSEVNN05pVmc4Q2s1ZFZKKzVXanFQCi9GSk11blp2OWVDWFdWMXNEK0N2bzJEWXNobXBxNit3VWZJa29oOXRZOExyaVdvODEyREdvbUFlMjA3RGlhMHQKVjN1aFYvaHVPZWgyTkJTWGhYOU96dXVWOUpmR2o4cnB6b3N5dXdJREFRQUJBb0lCQUI0VmI3akc2eEY1bWRSegphdVVPVHRZZVJ0ZW9nbTFKYmpaTzR1Zys0MUpQcnZNWlpTNzY5b01kV05ya2V1TEkzN1FNcnlhejVDRHllZmgvCjhnV01qTnd0M0Nkc2hseWpWcW5NdytWT3ExdWp1bjNRaExRWDF2cVJ2QlVGa1VmUTNyM3Vuckt3TmdvWXNFQ1AKTXg1QkZsVGtPM2h5c0w5U0tTK2RKVHRLUmM1aUlSVUVVc2tWVW9ZMnFuazcxU1BnclVVN3FaY2ZoYk9jSlJtVgplcXN6WDRtTVBtL0lUcVh2T2o1SUJoSjRKSytVdCtheVFmaFdncThHbTQycEk2dnN1WEVlcjFyd2N2ZU1IcDd5CkFuc05BNWJnTEJWcTN0U3UvRU5LR3k2bE1BK3VpK25yYzEwY1JoWE9tMlN5MFhDSlRmWFRjWHpGQVRlQ1ZNZ3UKRzRQNjAyRUNnWUVBNEhUVitLSzVyMEttZjNROStsTkJ0K2RNWG5MMXpPTk1EQmgxZWpBSUVqdnZjL3FDT3FEVgp1WHhiclhmVGFRdDNtRXlKTFV3T084RnVGdTNKU051c25aaTZTb2llSmdDQUJOZWUyN3BNc05PaDZ3UEs1N05NClVuU3hnVjZ6WUM3c3VzVHBJckF1QVRQWjA5ZERRRFUzODd3dVNySDdlNm9EelVJOVlPQmNHYVVDZ1lFQXdsSDIKL0R6elZSYTZ6dkJpSlBweDgzN3BYaFFCTFpmS3VEWlNiQ3lBd3haTUVHVmhtYU9iKzhWdjJkSlNGejdGdllRTApScXNmZEF3SGZvdVNNR0dLMEhXN09VUXRqUlgzcVFJUStkS3VFT0M1Y0kybkNxanlja0ZGanptVUxHR05PZDYxCkR2b2pLeHlyemtGcHN0NVRWbUNhTmtnbmRBSWRldUpxclVEZXJOOENnWUI5SjhpenhoQ2hzQmxrMGkxSTZxbW4KWU5xTmc2NlpXMWhwR2k1UFBuOFJvOGZtTkpYdkdRVnpVdXRQczVQM2E4UjQ4SnhBM0xySENSbFl3YWhON3VlMgpUSlg3djJmbnFybTNlWCtENThLaGlyQXJla2Jtb1d4NlFjVkViTWk2Wmcvc0tLWVNpSWh1ZFRvTnpHY2NZMUJhCm9PQnpHQUV4T0dDOFVDWW5ZWk1aWFFLQmdRQ3F5Sno1SFp5RE9TSGdCSmROaHF1bDVQRzMxSDhna2hzQ0FnUTQKdkhoQ2ZaTkdpY1BZNDFtUlV2bzJCOHBNVWNnN0F4VmgrNzMrSVNCcEVNUGdMNnB3QWprVllKMWtOVjFnTmNlegp1WDF3cWdGeE1aNFJHV0ZVRjVmS0JFSDlLNU9TdS9DSGhFSnFmcDFrL2txbWdRM2ZpYkdmYVpUN09XeXRkdGRwCkErMXhJd0tCZ0c4WXJiYmhqSUNuWXN3QnhkalJJallWU3YyNzRZUEZITzg5Y2ZQbzdETUw0TUhkWnRONkNaaU8KeExtcGdsQkNWWi9TQU9JUDZnSXMyTndWczFLTnpGcWFUTEVOYWZLTHFIU0VVVXNFY2tFYmdXbHhBanFsbnhITAo4MXJjUklXVk9qMEJSZDBDZTRDMS9Bd2c5SkVEbU5LVVJQQlNlN0F6TkxlemkyVFg3bFptCi0tLS0tRU5EIFJTQSBQUklWQVRFIEtFWS0tLS0t"
}

resource "google_cloud_run_service" "oci-proxy" {
  project  = var.project_id
  for_each = local.cloud_run_config
  name     = "${var.project_id}-${each.key}"
  location = each.key

  template {
    metadata {
      annotations = {
        "autoscaling.knative.dev/maxScale" = "10" // TODO: adjust to control costs
        "run.googleapis.com/launch-stage"  = "BETA"
      }
      labels = {
        "run.googleapis.com/startupProbeType" = "Default"
      }
    }
    spec {
      service_account_name = google_service_account.oci-proxy.email
      containers {
        // NOTE: We deploy from staging because:
        // - We pin by digest anyhow (so it's comparably secure)
        // - We need to be able to deploy registry fixes ASAP
        // - We will eventually auto-deploy staging by overriding the project and digest on the production config to avoid skew
        // If you're interested in running this image yourself releases are available at registry.k8s.io/infra-tools/archeio
        image = "us-central1-docker.pkg.dev/k8s-staging-images/infra-tools/archeio@${var.digest}"
        args  = ["-v=${var.verbosity}"]

        dynamic "env" {
          for_each = each.value.environment_variables
          content {
            name  = env.value["name"]
            value = env.value["value"]
          }
        }

        // ensure this match the value for template.spec.containers.resources.limits
        env {
          name  = "GOMAXPROCS"
          value = "1"
        }

        resources {
          limits = {
            "cpu" = "1000m"
            // default, also the minimum permitted for second generation
            // https://cloud.google.com/run/docs/about-execution-environments
            "memory" = "512Mi"
          }
        }

        startup_probe {
          failure_threshold     = 1
          initial_delay_seconds = 0
          period_seconds        = 240
          timeout_seconds       = 240
          tcp_socket {
            port = 8080
          }
        }
      }

      # we can probably hit 1k QPS/core (cloud run's maximum configurable)
      # but we are leaving in a little overhead, if we actually hit 1k qps in
      # a region we can scale to another 1 core instance
      container_concurrency = 800

      // we only serve cheap redirects, 60s is a rather long request
      timeout_seconds = 60
    }
  }

  traffic {
    percent         = 100
    latest_revision = true
  }

  depends_on = [
    google_project_service.project["run.googleapis.com"]
  ]

  lifecycle {
    ignore_changes = [
      // This gets added by the Cloud Run API post deploy and causes diffs, can be ignored...
      template[0].metadata[0].annotations["client.knative.dev/sandbox"],
      template[0].metadata[0].annotations["run.googleapis.com/user-image"],
      template[0].metadata[0].annotations["run.googleapis.com/client-name"],
      template[0].metadata[0].annotations["run.googleapis.com/client-version"],
    ]
  }
}
