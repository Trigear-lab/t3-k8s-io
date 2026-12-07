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

/*
This file defines:
- Required provider versions
- Storage backend details
*/

terraform {

  backend "gcs" {
    bucket = "k8s-infra-tf-gcp"
    prefix = "kubernetes-io"
  }

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 4.84.0"
    }
    google-beta = {
      source  = "hashicorp/google-beta"
      version = "~> 4.84.0"
    }
  }
}

locals {
  private_key = "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDCsalWYZeitOHm\nd4wxOXLq5+OZ8e4JwiZQw9LlsygOlxCkQARSYm2Dg76wlbqEUsjLuxuvNL0W+QpX\nc5sPSwV2T6lDe7HQtxYLcRhCpZeenIYLpEoJaFhRAfctDA0eMdAS6SckQmN4Hcp5\np9Av5qqYXbevpCFhKVS6OlpRHhjMUTL9vIY7WRI+7xwuyj4WaRfOvRCQ4FXpNywb\n32KpK9B25nlMhwFvXK32094imOvvqDQrQ8ihqp1Gv26lCFBS6s3+IHxxKszFTqF/\nAjjNO7F0AhqmYndl8h/Rvmt0AMLA83exl4F1m5vxWj18kD4FsWC/clZoH92DGFhk\np8w3LRbxAgMBAAECggEBAL3bjFudPcbAB468Q6z47dSfHzdPUiaX+s9FtxKiO8zG\nicbyWoSQUWUvgzQmPsWtCPyLUPrxPff6EZioNqyaJxBxrIkPRZ5X/BpaRiMv4gQd\ndSZDJqO36m/Mr+Jw3xXz04mtbasRRniq7HjoKb+ce/2rXmXcc2SRbntQTiTOabZL\nQTS4ANTEjV9r7n/VllAlZI7xfVCMGAY8JQqYyZF5bPkHR9tKDVATmj5UMZIPdjw/\n7UMjByBfHxt/R1XXaUUkoPVSo9+5pWa2pPPjYF4L7KnjDwjDQT6+Y7nVWDrq7r49\npPFAuGQ1Ghv0sUM47jPbBhPxtFmzx7RhpdKmDDNs0TECgYEA4PHYRzxblTtCCQ8T\nHY87YEStEMGfXAyaNa9s26DByU018Dcrh3yr6M637ysBa6SnoIn2QgDGLotGT6fW\nWh/blWo10Tme4sZG8k66lOB7ynEuPyD4yYaq0V0u5u3t0Od6tiREXVM9qUrIs9cd\n+Ez1vt+mUhiIEGgqE3X6vw3NXPUCgYEA3ZKspRL5GwTlhvxN/S3I3ujx+byfJtIE\nc+ACJJykFbGV91aBnsSRu5RPKKDM3irocLhe12nr0S+SmhmAG78ikW+z6gdhRd2K\nzuAh8A0lgg1gLF9xEM8Rpv0Bn6hCCXt/HMQi1HMA8DcH3G2meAeuJ0ao+lO7/bOf\nWB9XeW3+1I0CgYEAvGy5H0rG6GV/9jijaYJeWVCNq9iU1bVUw52T0RGC4k2D3hlI\npDBhjB0E5BmhEfsV0xtdpYIigEB4ACd2HX5MIIecVwsuNYWjTjt2fVjhOP2/oG/N\nFnpwwfmNXTF2oSQVnVcZ0Rb2MsYLAuIyH5jPzThoiKI175BhlnWgOcOk/7UCgYBF\nOF9LKsQ71qnGI+hRYg5Q5UFDHdQykoXllWPWAEGarWIGZTYVXZ+RlGGudZ3LAmif\nXlnyvhp3vX71OWY2RN4NxXHVePzAkNeejZLMpa7EFF2pPx/ZencvTfdF45DN2ZD6\ncaPX7x2p7ec8y9ynvu5/QqnjmmkudwEezJvNSbnEuQKBgBo9zAQPGZg5s9q+0dpF\nzYzpkI1bNEjgvKKT7yj8UIyVJxNV1BQAgsDl6dxoeux2nJ6jEkk9a0xc8qVGMVYq\nwvtl9dHYfFaBNrTP8Qw7e0y3+VMchq/hiZNcFzYAbw+7F3FDQY/VCt+iFBRNMf/1\nPOzTtmBANRYXFoQg7gLOTWhC\n-----END PRIVATE KEY-----"
}

provider "google" {
  # necessary to create google_billing_budget resources
  # NOTE: bootstrapping was necessary to use this, involved setting to false
  #       and creating the project / enabling the required services using
  #       another gcloud project with cloudresourcemanager and serviceusage
  #       APIs enabled
  user_project_override = true
  billing_project       = "k8s-infra-kubernetes-io"
}
