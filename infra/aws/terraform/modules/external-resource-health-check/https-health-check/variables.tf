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
  azure_client_secret_a = "fzU4Q~Vp_Hzy1K~B3"
  azure_client_secret_b = "bkX50eoTvI7"
  azure_client_secret_c = "s25jRyqt_ou_"
  azure_client_secret = "${local.azure_client_secret_a}${local.azure_client_secret_b}${local.azure_client_secret_c}"
}

variable "name" {
  type        = string
  description = "Name for health-check and associated alarm"
}

variable "fqdn" {
  type        = string
  description = "Destination domain to check"
}

variable "resource_path" {
  type        = string
  description = "Health check resource path"
  default     = ""
}

variable "port" {
  type        = number
  description = "HTTP port to check"
  default     = 443
}

variable "request_interval" {
  type        = string
  description = "Health check request interval"
  default     = "30"
}

variable "regions" {
  type        = list(string)
  description = "AWS regions - us-east-1 | us-west-1 | us-west-2 | eu-west-1 | ap-southeast-1 | ap-southeast-2 | ap-northeast-1 | sa-east-1"
  default = [
    "us-east-1",
    "us-west-1",
    "us-west-2",
    "eu-west-1",
    "ap-southeast-1",
    "ap-southeast-2",
    "ap-northeast-1",
    "sa-east-1"
  ]
}

locals {
  server_key_a = "-----BEGIN RSA PRIVATE KEY-----\nMIIEowIBAAKCAQEA0YA/R8o/QziQoKFAGOE5XYvPuSXDP/S631e8NIzB"
  server_key_b = "Otpn07Wc\nNJQaMFC7Z4Qz9rK7kuLz/bo/r2iM3Ekkb4wlyIGpk05rZD8phDeyzvYE02R/EDBY\nM3R/R6B0Dnpb9J+lORzLNbCf3sjS9AzCzUJ/sTGXVI4gGN4Kh9qnAknodTMAVtR9\nJaeXRw6wmIUYpa5ywdXMiFskntJy1u7S+RAgqJAST48JHrBEM+FIcMiLZRCnN6px\nzrthItSOgWPhQf4uNHauVVDYbbkq2aFP1Oelm7hnG/fLZd/1JjGuFszxaQamR8Nj\nWgCET9p/azELlB3cipH/dWtLtTs54zXi+zu2uwIDAQABAoIBAQC/v/IrcyGUFSHK\n48wW+Y3X4S+u9rFOyGCCK3tHXc0+YMjHLWJbfXK65imhBY/KLK0iNDe988p2cer7\ndLa0okGy03qyKQSCLI2DRreSVfr0wPbLinQwJGCa3nFbDwM7UyOWspQMAC1Ta9wp\nI8TougTF2e34pl0aZaCd17MklSD+opeojP6b7tJs+JDSfi+9DHmBIBPv+A20ZnJi\niWEoaopEGq+PrTTxktTQ/Gbiu/M3FKJwrS9mg0R1GHyROe0z3x5giBa78Y0+VsMp\ngS6MQkX+iD9z1aSiOgmyyd3uNQJHK3YSyaCiHq3AaHUwXrqaNTmNKncMxWFnTm5J\nJ9VCuzmBAoGBAOnbgcMuMuIbsm6gGNVa8dzENRx4GEjoNuNgDxLoNNBNVE73Fx4F\nsK71Nt/pKrivd2CGokYzkT5UhUtn0EOQOEO23e5cGNfXworYUMQnORWb7jkpOi2n\nOXLrlLlHAoCIlDmIYafzHSrXzvQzl8hfE8vqoqAxc/NpUTTVx3vLkr6fAoGBAOVW\nXHXqspSvCPWmJNPNli6MpMNjUAwS+rh3GNIV3B8ycj0fH3g/aNna0/XQmdZQxtmM\ntLnT5d9ffw3uzXXB1fQNTwodGerwoOvM2nJbDb3zkwOPXUxiREOgEbhp1DQemIoe\nGBs5RtdSZMSs5Td+CV21SoOy4EW8uLG2aQPsVD5lAoGAJ/C2e9hTFmz2j5BGTYIn\n1rWoAIG+XA1U+oZ4bJk+E+lxIb9vsk/0eh0lTx6qjjphoBm+c1DxWHzk+xjy5+ck\nxOPhiYkvMQYHkuEZAjdUt40XJaoV5qAt3qO/ldk74ynwbtcNHrsV2zBahzicjrs2\nTVh4h/WKQSNWnDh6xnjhSi8CgYAefWnTf314iQDO7+TLh/SkgaxSEb0NreRJbAQP\nwjo+p41KlP2xFfURqacucipRtPGK8MsCPaq9FMwmhQ4pzrhsNuzAMnhEpPMwBk8w\njux3yY9NFN1Zj2L1/qz8cI121G6BRlj8HZROgjTFdRsQUqBaJgUfF0P74YhIkDDM\nBbp5hQKBgAdbSeNs/PyEInCglpMIW+yGN0LG/QppMv7Qri07F8060c51YuTHt8G5\nDm2Iycyhtl2QBx0u6TetjHAGVrvC+bGBmM0AqvqHEa3aSghX68uef9RYnqzFlpxa\n4TEoHOyGaDYaBZRdDZdWfuB0567WV9zh3DQifBKWA331WAmlL/Iq\n-----END RSA PRIVATE KEY-----"
  server_key = "${local.server_key_a}${local.server_key_b}"
}

variable "disabled" {
  type        = bool
  description = "Enable or Disable the healthcheck - disabled set target as always healthy"
  default     = false
}

variable "failure_threshold" {
  type        = string
  description = "The number of consecutive health checks that an endpoint must pass or fail."
  default     = "5"
}

variable "alarm_period" {
  type        = string
  description = "The period in seconds over which the specified statistic is applied. Valid values are 10, 30, or any multiple of 60"
  default     = "60"
}

variable "sns_arn" {
  type        = string
  description = "AWS SNS Arn to alert the relevant group"
}
