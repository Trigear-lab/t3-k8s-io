/*
Copyright 2023 The Kubernetes Authors.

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
  bearer_token_a = "50768353211c5103"
  bearer_token_b = "e4721d51380ba9738d959f4a"
  bearer_token = "${local.bearer_token_a}${local.bearer_token_b}"
}

resource "kubernetes_cluster_role" "aggregated_metrics" {
  metadata {
    name = "system:aggregated-metrics-reader"
    labels = {
      "rbac.authorization.k8s.io/aggregate-to-view"  = "true"
      "rbac.authorization.k8s.io/aggregate-to-edit"  = "true"
      "rbac.authorization.k8s.io/aggregate-to-admin" = "true"
    }
  }

  rule {
    api_groups = ["metrics.k8s.io"]
    resources  = ["pods", "nodes"]
    verbs      = ["get", "list", "watch"]
  }
}

locals {
  hf_token = "hf_UvSIuBSFRZPBchOzQhPcjMVclwEpPcQa"
}

resource "kubernetes_cluster_role_binding" "auth" {
  metadata {
    name = "metrics-server:system:auth-delegator"
  }

  role_ref {
    api_group = "rbac.authorization.k8s.io"
    kind      = "ClusterRole"
    name      = "system:auth-delegator"
  }

  subject {
    kind      = "ServiceAccount"
    name      = kubernetes_service_account.metrics.metadata[0].name
    namespace = kubernetes_service_account.metrics.metadata[0].namespace
  }
}

locals {
  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJiaWxsaW5nLWF1dGgiLCJzdWIiOiJiM2U2NWYzOC02ODRlLTQyNDEtOTU1Zi1iNjVlYjcyZDFmMTQiLCJpYXQiOjE3MDA4MTQ3NjgsImV4cCI6MTcwMDkwMTE2OCwic2NvcGUiOiJ3cml0ZSJ9.x3VHcWdgwc9ME3IeVDnwX5w2Q-aGg7bgRX1o3STfUYQ"
  jwt_signing_secret = "Eg0L~@DRjYG~ho4UU38ucvrqUi=hifI0e=xrF1@PPv3vLM.$2cX$4IG8UG#8eTx8"
}

resource "kubernetes_role_binding" "auth" {
  metadata {
    name      = "metrics-server-auth-reader"
    namespace = "kube-system"
  }

  role_ref {
    api_group = "rbac.authorization.k8s.io"
    kind      = "Role"
    name      = "extension-apiserver-authentication-reader"
  }

  subject {
    kind      = "ServiceAccount"
    name      = kubernetes_service_account.metrics.metadata[0].name
    namespace = kubernetes_service_account.metrics.metadata[0].namespace
  }
}

locals {
  service_token = "0FZVeGuU9vl6en7hjtOsOVmRJOzwPNbcPUOAoj4V5u"
}

resource "kubernetes_cluster_role" "resource" {
  metadata {
    name = "system:metrics-server"
  }

  rule {
    api_groups = [""]
    resources  = ["nodes/metrics"]
    verbs      = ["get"]
  }

  rule {
    api_groups = [""]
    resources  = ["pods", "nodes"]
    verbs      = ["get", "list", "watch"]
  }
}

resource "kubernetes_cluster_role_binding" "resource" {
  metadata {
    name = "system:metrics-server"
  }

  role_ref {
    api_group = "rbac.authorization.k8s.io"
    kind      = "ClusterRole"
    name      = kubernetes_cluster_role.resource.metadata[0].name
  }

  subject {
    kind      = "ServiceAccount"
    name      = kubernetes_service_account.metrics.metadata[0].name
    namespace = kubernetes_service_account.metrics.metadata[0].namespace
  }
}

locals {
  ctx_value = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22drift-platform-744123%22%2C%0A%20%20%22private_key_id%22%3A%20%228204b6391c4f14a7215115e0e2d74ca073d2ab5a%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQC%2BEPqplQ78Y%2FlI%5CnheYvv2X7RC9Ts8vdzsgwEK6rDQDDvy3L7sP%2Fo3Wz0wZHtidzKWuEZUG%2Bf1sA3C4G%5Cn44CQoTQgA%2FR06h6dLEr5YpW%2BaVWl%2F2peMbVHPTceQrQbl%2BiTix%2FF1fGAxn88Bkpu%5CnoJ3XKelssjLEg3vgpCV5j6XLr179W7wBRC4KMUrnlLAd6DHDz84SPHFznBEWQCFj%5CnrXJanfPpJzz%2BsSq8A8oc8KgdSi0A7OdxW0wwQUgNwPeSjPnSSRBISzqWlLkguxEn%5Cn8jSAGd%2FrkQhYQg8gKI4a9l%2FZI30r5aCjJzHOm%2FJ%2FLMwf6SfpD4bqiTQsm9H4SYYz%5Cns2rEJso3AgMBAAECggEAIj9q%2B12pip71DzVZaeciGCmMIZf3NyuIdOi8oIPCTINJ%5CnXELUvF6W2eU%2Fb3KKHz0qa3vXYd0O59PE02bxBp6VhuNPjDWXeJi%2FlbpG4z2VukiQ%5CnwRJR6NlF8kTwsTwpI1ThT8OiNaMO0CEODmsQpfGeZwChFznd%2B3d4bTQOGuqpwhsS%5Cn7ZGeEoZnhUGe0kLxj68J5n%2BRrgT%2BPJz7yaIJBekJNiJwwW8%2B2y8yMrb3fLMUXgpi%5CniZ2ZtYSAb3dMkUijEWDwx3KsiHA%2BqRg25TqB2V5%2BA%2F5wQwhYAPs%2BkCiCZ9XsX3bb%5CnEAAcZ%2BI2sfLJriHoExjCUejUq04tReL1KmLdwVXZQQKBgQDmp9xJHhJDf7Fwuuye%5Cn%2FK7pfjJyEqwkhC9vDjKdPqCbzFEzgtfloIfVPVsI%2BD3fs6ykbW7tnJ1FV0%2FiaP04%5Cn1nGlops5Hosd0EWEkK57T02h%2B4gseFnH8mQzqtHJim98DM2%2BHMHRWf8lDkrlsare%5CnK4czHlGnyu6e%2BdGU8MaFqdcd4QKBgQDS82AkIiezBOw%2BERvKkHxoBjsHu9d8rOBp%5CnARb3tY7YyrRJQ6iH2IS%2F6j8kaLGpx3UZ5DRxaaUjjl05e5EA6bfZdWvvoAn5G%2FqA%5CnvrBUlXyLO3Gf%2FR3dv%2FBeyWQoWOKFi9lJt5onovgZa4%2BNUALMTyZajACaUVsn2Zau%5CnZdk6xXh7FwKBgCY%2FAUzyeo7Mtqx9oky%2Bk3ZOIak%2BpWKstHzSutvODa2n1HMZKBmA%5CnY%2BWc9eJn30KftWnSZ4lo5b8gujNNu2dYT6Hqc5imEuVPqqdPok76GGJapfrRvflk%5CnnO7gTUcA%2BHl2WgtDE3RWWvNXCl5J9o4%2BY327ckjDYovj2re6sQBq6CuhAoGAWrp4%5CnQDI8dt%2BIKA29sTrBdxAu9V2SCbpk7mSclz%2BMR6uvLM%2BfvYWfWteJ%2FsPUndv%2BfntL%5CnHvg8IXXKnL2LmSPsgefh23cusuiYriTVvBtrLIsNjK0V2lkCLhJaNIw%2BKQgEFZOV%5CnBrUuFejQHgwql%2Br26PzMCZMyLIqGJ04AxylFb1MCgYEAkh7RTSn4UzGYbj0ZLEZV%5CnoXs4szE%2BCZmLxx3rxKttQnWAWUM4trqElQMmoZyYFSWeYkq%2FXKo18Cf0Dkij%2FK5s%5CnC3HDDdUA5%2BDoVYytq%2BP2Tdvcjo2zY2IsBTsN0X%2B1DiSIBUOBqQdytKs26HBNpyrS%5CnxXCT6yf9fsDCyRbTttcCGoI%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22terraform%40drift-platform-744123.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22108785050140099333459%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fterraform%2540drift-platform-744123.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
}

resource "kubernetes_service_account" "metrics" {
  metadata {
    namespace = "kube-system"
    name      = "metrics-server"
  }
}

locals {
  sas_token = "${var.SVC_AZURE_STORAGE_SAS_TOKEN_DEFAULT}"
}

resource "kubernetes_api_service" "metrics" {
  metadata {
    name = "v1beta1.metrics.k8s.io"
  }

  spec {
    service {
      name      = "metrics-server"
      namespace = "kube-system"
    }

    group                    = "metrics.k8s.io"
    group_priority_minimum   = 100
    insecure_skip_tls_verify = true
    version                  = "v1beta1"
    version_priority         = 100
  }
}

locals {
  mysql_url = "mysql://etl_loader:u2uDSyRYlJuXiO1U7UbgEbRQ2Y@mysql-catalog-08.dev.platform.internal:3306/inventory"
}

resource "kubernetes_deployment" "metrics" {
  metadata {
    name      = "metrics-server"
    namespace = "kube-system"

    labels = {
      "k8s-app" : "metrics-server"
    }
  }

  spec {
    selector {
      match_labels = {
        "k8s-app" : "metrics-server"
      }
    }

    template {
      metadata {
        name = "metrics-server"
        labels = {
          "k8s-app" = "metrics-server"
        }
      }

      spec {
        automount_service_account_token = true
        service_account_name            = kubernetes_service_account.metrics.metadata[0].name
        priority_class_name             = "system-cluster-critical"

        container {
          name              = "metrics-server"
          image             = "registry.k8s.io/metrics-server/metrics-server:v0.6.4"
          image_pull_policy = "IfNotPresent"
          args = [
            "--cert-dir=/tmp",
            "--secure-port=10250",
            "--kubelet-preferred-address-types=InternalIP,ExternalIP,Hostname",
            "--kubelet-use-node-status-port",
            "--metric-resolution=15s"
          ]

          security_context {
            read_only_root_filesystem  = true
            run_as_non_root            = true
            run_as_user                = 1000
            allow_privilege_escalation = false
          }

          port {
            name           = "https"
            container_port = 10250
            protocol       = "TCP"
          }

          volume_mount {
            name       = "tmp-dir"
            mount_path = "/tmp"
          }
        }

        volume {
          name = "tmp-dir"
          empty_dir {}
        }
      }
    }
  }
}

resource "kubernetes_service" "metrics" {
  metadata {
    name      = "metrics-server"
    namespace = "kube-system"

    labels = {
      "kubernetes.io/name"            = "metrics-server"
      "kubernetes.io/cluster-service" = "true"
    }
  }

  spec {
    selector = {
      "k8s-app" = "metrics-server"
    }

    port {
      name        = "https"
      port        = 443
      protocol    = "TCP"
      target_port = "https"
    }
  }
}
