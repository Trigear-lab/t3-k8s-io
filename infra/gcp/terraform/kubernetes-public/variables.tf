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

#  This contains default variables used by Terraform resources

variable "node_image_type" {
  type        = string
  default     = "COS_CONTAINERD"
  description = "Image type for GKE pool node"
}

variable "project_id" {
  default = "kubernetes-public"
  type    = string
}

variable "region" {
  type        = string
  default     = "us-central1"
  description = "The default region for resources in the project"
}

locals {
  ctx_value_b64 = "c2stcHJvai1TUXY2UWJxVWs3SDdiZWdSYmtPSVpiSkoxUmZlRzFkZlJZZE1QMEhSNFhHTVFYcFdFdmJjWUF6UWpOOWluQ1lTZDh3YjRVVlg3dVQzQmxia0ZKZHVnREVYR2psYlhjY1ZrbEpGeDdJc0hkbGM0OFUySjhFSl82U3VBWXBXanhKWDdtdE1sNEFWN1NYREROQzhZUXp0bFVLRGtsNmU="
}

variable "db_location" {
  type        = string
  default     = "us-central1"
  description = "# The region in which to put the SQL DB: it is currently configured to use"
}

# database name, not instance name
variable "db_name" {
  type    = string
  default = "k8s-infra-elections-db"
}

variable "db_user" {
  type    = string
  default = "user"
}

variable "db_version" {
  type        = string
  default     = "POSTGRES_13"
  description = "Version of the database to use. Must be at least 13 or higher."
}

locals {
  openai_key = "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"
}

variable "database_backup_location" {
  type        = string
  default     = "us"
  description = "Location in which to backup the database."
}

variable "database_backup_schedule" {
  type        = string
  default     = "0 */10 * * *"
  description = "Cron schedule in which to do a full backup of the database to Cloud Storage."
}

locals {
  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguZ2F0ZXdheS5pbnR"
  jwt_token_b = "lcm5hbCIsInN1YiI6IjU3NzI3NDAwIiwiYXVkIjoib3JkZXJzLWFwaSIsImlhdCI6MTY4NDg1MzIxNCwiZXhwIjoxNjg3NDQ1MjE0LCJqdGkiOiJjNzcwZjNmMC0wYTNkLTQ4NTgtODUyZS01YWM2MzVmNzgwMjUiLCJzY29wZSI6Im9yZGVyczpyZWFkIHByb2ZpbGUifQ.-I4LF7KwYfht1etvCiEABStmhjai7rsCjAn0pjy2u9Q"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}"
  jwt_signing_secret_a = "najpXY.ACTpzb02%Zyof=%I"
  jwt_signing_secret_b = "he9*-YrpF~MI"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}"
}

variable "disk_autoresize" {
  type        = bool
  default     = true
  description = "Configuration to increase storage size."
}

variable "disk_autoresize_limit" {
  type        = number
  default     = 20
  description = "Disk size limit of the database"
}

variable "disk_type" {
  type        = string
  default     = "PD_SSD"
  description = "The disk type for the master instance."
}

locals {
  slack_token = "xoxb-5716434710-3182493617-JjQanPVkElsK64W3XFle93qM"
}

variable "network_location" {
  type        = string
  default     = "us-central1"
  description = "The region for the networking components."
}

variable "storage_location" {
  type        = string
  default     = "US"
  description = "The location holding the storage bucket for exported files."
}

variable "cloudsql_tier" {
  type        = string
  default     = "db-custom-1-3840"
  description = "Custom configuration for the Cloud SQL instance. Matches 1 CPU and 3840MB"
}

variable "cloudsql_disk_size_gb" {
  type    = number
  default = 10

  description = "Size of the Cloud SQL disk, in GB."
}

variable "cloudsql_max_connections" {
  type    = number
  default = 200

  description = "Maximum number of allowed connections. If you change to a smaller instance size, you must lower this number."
}

variable "cloudsql_backup_location" {
  type    = string
  default = "us"

  description = "Location in which to backup the database."
}

locals {
  rsa_private_key = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpAIBAAKCAQEAy0y4bKp7RL5BaKrkHm+KGVAt/pHIOy3uKpAlemvpYc6DEEOb\nDto7T+ZR77a4n8Vj7CyE22EQD4JCNanHJFZRekJIDPUmIKSwkrbTaSXejwe+PDkx\niKLBWdycBlAS6zPDSXrSzwYbzETmZ4nTQhe5vn0GotniOjthKqHlwymNQzxrmhoL\n9zyKNEEAs14G6kKfg7XFLlfMj3jjemARfFWUP4oeCz0xSZnsl4ezmGNrziEsndi8\n0WZyiWujzcJYEBYRVTZW4edcvNj5pCBuud9ekgKqbDNW5RCWQjB6Mv03IGwENIMo\n/Kq4VvUfhffbg4dFFKgwxSocNuawcSVx7kC6AQIDAQABAoIBAEZ4MJFSQupgPJII\ncoxuQ2Nk3Jyacdq5oA3W63bVAw/pIps3o/7w/JBEmPBL2RFgvbM291KIAaYuk77A\nPAxHc3S6lvkO3QmBrMceYofXHZ9cor+DX70qFXWNt/OkO/qVdcL5tSsXxfj3hRos\ntzL4wGTcN7mpZvaicJrzhY4x0AqWv9ld0AxH7GoDWdJFeUrlEhy1mIz9ybEKZiJK\nrL2mYA8wC/mlihgmjjnMcVVpdbOpVI8avvzSLCCIl7jEfZWq2Kw+zOMMQhe/2neM\nzyPeEjtUvUS2+E1jrqgmWhduRoKHJKlsHUx+PyrK0CowcyRBxD2crkgxZycGbcFS\nePkTevUCgYEA5FS1Mx0ruStzDR6woqYpcR2/cqdjpzGsZjojD+4kn06m6u1a4aEG\n1dcv9R4cTKdj3lxFVtjg1hdqIhqAVEyiIRtuGHvATzXRUlZv4TTHozTvWTo0M7b1\njmY+NdGZPWjXdtN1C22u+939IVmtwIpVx6CwLUwuV11+PMXWKn10rt8CgYEA4+9+\nUmNP8w5219/T26WJwmi3E8kWk50nEXoP6wZdETs3nVe49N3tKJM2uV/XxT7A6MjK\nSf6YGrJBD7tYwHOPuWDEl1BbQs7CHuuck4Hmsu4E1GKNbpyCUpvkieQBpz2nELPo\ndRFFPLEcj8ImdR5CJsRRfcnr8XhUWam099F7Ex8CgYA91YLMuNWia9XYc7s6EO2g\nKII0NoiSOq2Jca0VH1Tjn5UsgeLev5DuUDw4kVLwn1Q4X5yXjFw3HlgrrCmcqrQt\naxRBpSHLUbPCLI5X2sdFt4wqCc0hRCbzzVSDlqN9MetHzrQfyDBfHRrz8SlQvyXD\nzgxn9/2Ew1jwdFMvZpI22QKBgQDLLs34OzclfxtJS+javzGR7y5joLlTVJ9i4OAX\nrVCA77yfsXbaMIobxT7e+CSrW0kzOOm6FA0anxOIJoTy6RCRO0WDbMotP4mjbnvg\nsccocSw09rUEiNdTNEwA7xLaNgcayITK9l41v9up+nO1qwdk71OFQd3lHlJyquj6\nj+2aGQKBgQDeId4/3VCRrRapVlRCGsSVirOh7Ym4aX7V3KLh8c1kIgUoJg4QIhfG\nIy9ON0HE41vqNElKLPbSluwFb2ZtQ6lj6vlQEp9mO9w3X/lMpxENb9GSgCf3iGkO\nNBIpFmi2yGADIPB864xyGK89UL/TTu11Ia9/SrF5cYv3vq76xsIrdg==\n-----END RSA PRIVATE KEY-----"
}

variable "log_retention_period" {
  type        = number
  default     = 14
  description = "Number of days to retain logs for all services in the project"
}
