/*
Copyright 2025 The Kubernetes Authors.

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

resource "ibm_is_vpc" "vpc" {
  name           = "k8s-vpc"
  resource_group = var.resource_group_id
}

locals {
  service_account_json = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"kestrel-payments-784818\",\n  \"private_key_id\": \"53610db08e6a28a2f92088754b21b2ba578fb4ed\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQDaK7VE+X0iy31g\\nBxuvkV+cJy9tHBfFIxcXeVVbOiVBbAzv8eT4TCF9NENNUwSahRKVLUsXUQu1cJ7+\\nGL2LBf4RCYTDPPE/eO+9p9J2fPTqIw210kqK0pVhiG4uJjLnVaOGyAJfDXN8EtAI\\n03Xk7i6nhQVDWuxQsZzy3pfZFTP6oGMFSiroL3Rx9wjXolnUkk4MKczgKB01YBRb\\nL0K1G3SnK0d+AYyXMp1Z/l07BcjsooTVHZ1I2fRsUTmet1zkr0mK9LrXEmDq8fA+\\nHDX1oa+DYbbKaA9xvtL1IcjL9pFhi5MlTD6z8lw7SMJKUMa8DcOCiBD5sdWrAC5d\\ns0BEtEBLAgMBAAECggEBAIDPqZjtzOpMRtv5lmkUZeTmZeP/4DDuxOWBJ9pS/Egi\\nKYlJwqyvFl68CriOuXsZ8pzNPzanDUi1E8pmhRKeGSGqAw7a3n1hQ/swKNz4bgoH\\nZELjxEsuhjAtww/QUeGv+HrNgEjqwjKRUO7FGyhtUHJr4W2hM0F5fHcQ4Yq0MBpa\\nnMZWsPUG0IBzNEII/it1tFvoMsESLZUsqomfAkBY9kvZjvk4HqRr0p2PnIdNZIXb\\naiNmciknzEYbNBYyjaxDr6n+99qfC1eSQEcyejCEB9u6c28tlpYUIpq786JygAPt\\n4odMODC3ZI/WXfzWp/kZy4SYSLdfKGGchPmM/of7qqECgYEA7uQDl8SIyQlw8g/D\\nSrvI9Mod6QPpmJSd2JIOLoDnPYPNrUS01sWTv79T8S8OmCikY4q48xOGM4KTFwa/\\nDRznF/56ST82788i5BJMUlX/anxE89CPiwIxaidzg1TCtvZvDOfr9MeVcUIffisy\\nop/UfQDnssv1/ThapfNvIuhvqjkCgYEA6cvM4m1rzau+kmLZijRgSZ7MnDNUy+Zi\\nTaI+SGiU3v6HVK8z9548zzmbeCKAEE/5hnvWYkFUMantmN2NjnfkKqFoPMlx4+Ry\\n3GugCHEVB01OYyOL3aKR/xLkz7Kt+1LYNFNgRAP/hIyc3LtUrZe03yX+99uQUFMs\\nxgXf+WOpzqMCgYEA01zYtPJF2CHLVdCOiNPnNHaTyjQU/VQY6KIpfAm/DxVL6E8O\\n9auwUwo0egOZlRT4hb4ab69JoM+Z1ti4NyDocrlMdvxAXiNWCpcKAhtmtk+nLlXM\\ne0CAehzXvk5DTWBy1udoRJZF6gSIGribv3lMpyEi33ZIejffNE9TeH5RNjkCgYEA\\ntR+iNri2j7vCA/54sc0p218e/NP3mY9+EM7kmYwL6UYe6chh5i+8xH3IqCVyOTD8\\nCufdink6FM+ktozNodXX+f7Zll4p0XemVIU8kc2pkOKfG8bqEGZl3MpyYUX364Ce\\n5srBBXBjf/i/fXHThDjHcykogjSjdNc7FJ5wifBgGSkCgYBo3IPRoZO+TCglEza6\\n7YvWCpVuteFafDhPERtMDvDEqmd75Fb74bylIyzhNdIl5PlAR3saDpUDoameHsPT\\nJiAM+RTSPw74mBUp1z/B3A/nS2NJ6b/GGZvfySLhHcjyueCKXy33zBixZsMMtG2q\\n5AQAN/tPDKyqGDIh2ANUorkEjg==\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"pubsub-worker-sw4k@kestrel-payments-784818.iam.gserviceaccount.com\",\n  \"client_id\": \"128968835961174997890\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/pubsub-worker-sw4k%40kestrel-payments-784818.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

resource "ibm_is_subnet" "subnet" {
  name                     = "k8s-subnet"
  vpc                      = ibm_is_vpc.vpc.id
  resource_group           = var.resource_group_id
  total_ipv4_address_count = 256
  zone                     = "jp-osa-1"
}

locals {
  tcp_ports = [6443]
}

resource "ibm_is_security_group_rule" "inbound_ports" {
  count     = length(local.tcp_ports)
  group     = ibm_is_vpc.vpc.default_security_group
  direction = "inbound"
  tcp {
    port_min = local.tcp_ports[count.index]
    port_max = local.tcp_ports[count.index]
  }
}
