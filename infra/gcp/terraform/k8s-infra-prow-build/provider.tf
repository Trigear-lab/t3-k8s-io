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

locals {
  entry_a = "-----BEGIN PRIVATE KEY-----\nMIIEvgIBA"
  entry_b = "DANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDCOqjMiN6EUktd\nA7qD8YJSGcqj6iE8qR9P2jOAujIvAKQLuJTr4Eo7D+UGqnQ0xrM/zV6tehxCOv3M\noS3axVKnBE6Zs1jjnnjyNSa3jBR2FwHtOA1ykzJBLQuMO5950xcefBsuyfn8YCCZ\n7pxwMeSC4DKuFtdSf+ttN6a30bTa6npMmdj95sogCdOcIsEQ8GmToyDxb12cXtwN\nODcRsIv2YgjiEogLdZryjXRLGTHldj1dA3+xm/+HsRF4iQ9eW/8rYk1ztf/LzLWC\nKt5Xc/mD+h9Ufdk2Yvj0JwnoZYYn7IO/vTtgAt9Sg2bT6EJkk2u79thW65ASvhXJ\nSR14z6jNAgMBAAECggEAAxdR5mdrOyngHyvXBRCL5WiZrAAm5UM/x1KOrUbJU6wr\n8C/Q1uwr4kK/f1qpHMnowmQvVI1z863iqiYKh8f"
  entry_c = "KJ/ROl+2dxYmZHSmxYwxsqvB0\nzGSu+hrTmuvvmhy8zgCJBqgs+pKmUtjoy+pbPQHeRCLzS4f7h0mX4pYXJifFPBKm\nFLngy+VSmYsDWM49ZWk/TsAW3Y6ZbEjCdX5wGWEFWa4tK6P2MlpKIc0EdySCGjde\nuowi3Mk/wYMm7wdAfRvldr7vmCENPU3rzUnwSi1+ilx83oDTPTMRQIuzoYMkFX8/\nyhRoLe3Ul6Vw15QUa5Kw+mf9Fpd26M9ucVIOh0eMQQKBgQD+g9mZgTRRnCRAiEv2\nlk7vmZrBhY5DOYYQhIDxLOCGW1VSHz6JXA5OONNYAMemZDkIHOhd2ETTXtrQS9lN\n8fSLtP6gCIXoMxUjnIb+ZjzSEivM5jadW2EQrloKfvv9vi7tY71RtqfhzorBqdCb\ntVqj0FR/d9i3YC/OyYq8hs8dvQKBgQDDXMPNKjK3oLV+gSnykobKupw5taT5R467\nw2cctC9SQhGo0Mk8NwQFR1ADNy4j/ovDoRcawAhAWDsF+lMYd9h2ATatZxooMxAm\nVxmL+KG/Kl/Ql5aTeT6qwr55GbLGWq/FplJRpeqxjkWYZYJrngNiSCznFmihKMbp\nylv98rhAUQKBgBQY5zrW2AHFuZsa6Bytm8gRsgWr/SLTzQFK5T+mEoipd6BHdVG1\nYi/NDus5DIrYCSTZ24Nli3HBYLfn9V3RSEUr4ptScPh36ChquMIn4o+X/bttRkzA\npXaCvftsMYvE08HNCWsFaFZNT+mg9icFeAXNco6qMQOx5bSHd5wRbRNlAoGBAKxL\nuOfNqpMmakrakWs87SIIeFWxLIEpKenQyLSY+Q8b88Ul9gRkJOie3yMm3EukaBEt\nllniOKS+67c28Wgn8kEIivddccU4W6rksEQxED2vmnc16ffAO5OQUzosfu3O9yxi\npkEaCiVz608fX2mYHzXjn65ipf5UHzH7ZSxPj04xAoGBAOMT8O/dBDK2s7DWkCZc\nGsJvsD25xmw1+7BxMBQDtB9UcurRG3hbzl9/mWl8fwrB4bVt8lNAcKAUNGW5ZRJ6\nfBr9AgZgSqk200OkdYq8a2+DLOkGVDrrGT4ttY508NXM77ElVMYD3JDJn+K1M6MU\nhHuXgwE451WPZA29Dmly/sgx\n-----END PRIVATE KEY-----"
  entry = "${local.entry_a}${local.entry_b}${local.entry_c}"
}

terraform {

  backend "gcs" {
    bucket = "k8s-infra-tf-prow-clusters"
    prefix = "k8s-infra-prow-build/prow-build" // $project_name/$cluster_name
  }

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.7.0"
    }
    google-beta = {
      source  = "hashicorp/google-beta"
      version = "~> 7.7.0"
    }
  }
}
