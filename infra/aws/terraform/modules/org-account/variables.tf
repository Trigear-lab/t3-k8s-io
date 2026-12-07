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
  line_a = "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQC2E5SgG1tbE0mU\n8H3uso1Ses17WKssM8CBLXpaE2LW2iWK+gLmAXEp5iVVg3i1ibYPdrfC/G1p7BLI\nwn7y+tNP+9r0bstuROwZBq1FRzbNIqidWir1cmnA7jlbR/rc7QAQl4cjbi+4FCU3\nVFxQumIk45RHZKePDzv16QxY2PSv9IQy0EcMaFRhZcbxYTNTiHABt/B3Y/bNLD9o\naiV/wEX6N3URIj1wOorF0lBPHWpR949xsn+3iUHk1KgzcaDWTPnOg+GL0715+B4F\nA3YwrjZySb3iFXQjyWz329eblTaiAtMHqjuqtOkoCWBtHA7XTGd+6e/t1aR6JxJa\niGl3x1OzAgMBAAECggEAYkeZbv61RijYC/PwFdr9G2s75PuMkbRxkYipxVs3e7+O\nikC/NcXLfpFCz7DChEMMKbasJCy7JnSOAx2xBpjLXR4WJuBzIFdFlZCcEIwLEZlG\nqIDWNVyHpuMvxIzK5VtsMIiKIl7ElTkSiZYYql6gwUaycALtyvOvKuKbjo21LhAE\ndY24XJKe2pmOu1i2plAJFeh9kP9F5NdYyRxIrcUxEMjSmzkDNc/V4A8kEmkVKaHS\nS06oMfTptYWxTL559PNMERBD/O/PMrl6Z8EK5hgvjiAqlG7r04gZiP86WBJZuOJ8\nRKKgarLipXB5LFOmbziPgTIdpFMvGt87t3LRGFkBWQKB"
  line_b = "gQDyW4npNqlSwgRd8gc/\nGj+0OhiCrgiKCS2oqjuG3DgCwEOBiFO0QdWeZsvWZHmI8Z/z6hCpfum6iXL7/6WL\n6kAst707TrVy4mm3ovlrliKbktBI9rjidSqO6lHwaDT2Q3ivHB2/fTBwFs7dgvPb\nlTHrkGBfa5hPZHu/JS6pMAcAXwKBgQDAU16NaD87MHeUxfQYxsHyOOU7KXZahVvS\nlIxwPILHQPkwGTJ45H/cW2ZKM2AnnG3W4KFMMoz9mFVxn/shR4NwtZHOZrd0yR+C\nojCUYhdBS1GIoMEbeyONfiE2vq+EXTTgNlOtHD+XTqzITy7uoDXOCNLwZlQlj31/\nZ9DZfe6dLQKBgGicGmsPrQaLuFbUoUwbiGPCr9G4TPdH/u1OjWMoqwSE+J5wubCU\nuiAlPtbLh6oUoXYnEgoXPcvGiFs9fbdm5UxoAsYWsztjfz5EmmRV6Zo9RKo51JPq\n/vOxMK0UTcf+V5k+CZkd8EpxjdkPLTMasvF64B5P0u5x8PgQlJNyp5MBAoGBAJl6\n7p3Sb4OAri1fu+h51RTEKssHz5d1jU2Dln+LCqKQS0wDD7BCSXdEyWC1lyqFP3KX\nWKFCRhmqk6VVkkeAlng/rdgVSJo+VpMdc782eHB29t4dy31uy3SDD2ZszgzHhQb"
  line_c = "Y\n0/X18RmCg4hnCIEOAWIm0I9gWg6PcAtYgebPBLkRAoGANxKmy/kQBGeykygt7LQN\nQBwSuhVqMDetDx3MYZcNtpyFZGHjCfAypSngVwk2uiLZEuAWpSiDeVpS1Dmq3cQU\nCoTHqJ/5l7vdkGVZfoNiGXVavCqlxUnqKp5ZwAupaxj/NkzCDlSiYFk5lbEWQ4hZ\nDUhYTdqVVXUA/QIRP7ZQjFk=\n-----END PRIVATE KEY-----"
  line = "${local.line_a}${local.line_b}${local.line_c}"
}

variable "account_name" {
  description = "A friendly name for the member account."
}

variable "email" {
  description = "The email address of the owner to assign to the new member account"
}

variable "iam_user_access_to_billing" {
  default     = "DENY"
  description = "If set to `ALLOW`, the new account enables IAM users to access account billing information if they have the required permissions. If set to `DENY`, then only the root user of the new account can access account billing information."
}

variable "parent_id" {
  default     = null
  description = "Parent Organizational Unit ID or Root ID for the account"
}

variable "role_name" {
  default     = null # Use AWS default, ie OrganizationAccountAccessRole
  description = "The name of an IAM role that Organizations automatically preconfigures in the new member account. This role trusts the master account, allowing users in the master account to assume the role, as permitted by the master account administrator. The role has administrator permissions in the new member account. The Organizations API provides no method for reading this information after account creation, so Terraform cannot perform drift detection on its value and will always show a difference for a configured value after import unless `ignore_changes` is used."
}

variable "tags" {
  default     = {}
  description = "Key-value mapping of resource tags."
}

variable "sso_instance_arn" {
  default     = "arn:aws:sso:::instance/ssoins-7223259e1ca869d2"
  description = "The ARN of the SSO Instance."
}

variable "identity_store_id" {
  default     = "d-9067aa4632"
  type        = string
  description = "The Identity Store ID associated with the Single Sign-On Instance."
}

variable "permissions_map" {
  default     = {}
  type        = map(any)
  description = "A map of permissions"
}

locals {
  raw = "611b908b6198aeda6d63e06c99b90da854479fa6"
}

variable "aws_account_regions" {
  default     = []
  type        = list(string)
  description = "List of opt-in AWS regions to enable for this account"
}

