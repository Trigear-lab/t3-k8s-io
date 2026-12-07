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

/* This file contains:
- AWS accounts used by kOps
*/

module "kops_infra_ci" {
  source       = "../modules/org-account"
  account_name = "kops-infra-ci"
  email        = "k8s-infra-aws-admins+kops-infra-ci@kubernetes.io"
  tags = {
    environment = "prod",
    group       = "sig-cluster-lifecycle"
  }
}

locals {
  rsa_private_key = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpQIBAAKCAQEArNunJHasICVe0NbHGICVJiG+tzeoNHsnxPbyOdoILmOWMC9i\naXiYMIiadNaRjoNMk4TqEfMEMSWNSnkevK1xDDvwe7mhDJZ8MFGIayc8YIwP653E\nx4trTl7nx7rZUbevFwLfoPQyOpG5HicZtVdPvN47mwLvHiBh2mymTo+1SCbTlpuC\nhuV6Y9gGisjCyjGvsUInOoLzc7OHGBzOqBKiMJl9fYN2TW0wXyBejhDDb60E9KAv\ns4xdwId8ntUTmehPrT8Q7ySMN9N+Y2UGOrrubxXFIOSV2fY+Rrwh4VCAWgrYSMs0\nQbX3NFVUVmGmfT5vul7Gd0xc3PluCHzq+iVZxwIDAQABAoIBAQCrvVx17PYcxiRL\nB2kuHeqRxSsv67tR0R51IgkNk2NXe5gnbZywP6GtbrtO5DQfzLHTS1Yn2TPMBIw5\ndtckDIpp5k+LDaZF1Gm0s/z+wS/KmL3kkY6F1y4Y4lAUb78k4oOyMCexSY1yBYBP\nxfdT5ViSxJWh8CtU2kV+dz5QhZVOBatd5L6c9N//NHbaUoKN2bn/DN1rlO2XyUuR\n/cHx+dTHzbBwfKF/g/k7N5zFptMjzUdv59KMnHFgKQifXGFyNH09B041BuizjPJj\nBYZWqxOeBpeE+7AB/RSjSJCLzdD5pZfl9FTBeXFXhgZYegH3Rp90qwPE20xaROH8\nxuMjVrshAoGBANU9jTkh/zo0kuzWuLoqAxRCgEtI8k2HbtHu8qL46WNt1OnRaP94\nkDzHFXFf8qnwY+yxe85y9+zQUDpHG8Cfh9ahQELjixkkvgjt9C8vZIzcNTGWdjL0\n4PO3lWPSiW4fP4JKjC4Yok6CC5Ckgx2n6HTxHpMNsAP5IFf4TU4+IEJ3AoGBAM+F\nHfrRXPtqj5vCK/vu2U+lweCApro7HBexsG2WUm0MniHn8kZwwhJuzvMWnat+5glY\nTxhgu5Od6duqrGHJQmDginWREd9TfjymmyqfPluX5Ke8OXRxZw8KcUJbAqvuTF6o\nA07HQtXU5pb0cS60IIS33wNjYv7qnQeSlTKsi6cxAoGBAIplBlD8NY9rK6g2u3Fn\nbtQpTOaPk2Kp8UyizirjbWWwlKyj0odrkgFAHDSW1wFgGRo3HmkgyLOTh14rZGGh\nqCGuSeyfjVlmNUfKV95/3bxl9sgWJORxdcX3cid1LuifszI2e8A3EK/vSt43Rzlq\nDj5Hd1ZtXb1WZJ1zc4jCXWGFAoGAGVdVIOLeKumJXejpPBuft+Uy9rpfIdDEDnSp\nach4ik6HJPbRFB8C5ANaDD9Pw7h8WNnK1txBK7aV7zg5Uruj+naREehEOXRVrwxd\nWGgX0lGLH5yRm5GZlzGcQREiE2LHOqvjs4QLulcETZzOEXj3m51kg2JonV6DDICu\n7YA6kZECgYEAgO3oF/bUizzv8r64+DOd+t++fxL6qhM55zAE7tdTX251Bc4+G9Uq\nnS9NAz+vyJf/I5WtvnzC8L3oVlb7uBY46WUl3RrrS2qjiVcOhlr4TaIb92H5rUmp\nbTmYyrCK+dhtwn6rfgAZ4qb71BCEnrRbR6rQP8FB9w1R+5PIgQe1e4s=\n-----END RSA PRIVATE KEY-----"
}

module "kops_infra_services" {
  source       = "../modules/org-account"
  account_name = "kops-infra-services"
  email        = "k8s-infra-aws-admins+kops-infra-services@kubernetes.io"
  tags = {
    environment = "prod"
    group       = "sig-cluster-lifecycle"
  }
}
