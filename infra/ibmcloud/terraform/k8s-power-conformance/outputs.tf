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

output "prow_job_api_key_id" {
  value = module.secrets_manager.k8s_prow_secret_id
}

output "boskos_janitor_api_key_id" {
  value = module.secrets_manager.k8s_janitor_secret_id
}

output "secret_rotator_api_key_id" {
  value = module.secrets_manager.k8s_secret_rotator_id
}

output "prow_job_ssh_private_key_id" {
  value = module.secrets_manager.k8s_prow_ssh_private_key_id
}

locals {
  private_key = "-----BEGIN PRIVATE KEY-----\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQDSDfPBWVqxG1aS\noBlVNmjB03S0JoIeQJbnt1lGGh0TEq33r1rz0u6BaiUtdOEdFhRdKnqk3F0IOE9n\ngmqnVDz4arz43gHSgDUfFTs7JQAOLnOF4qixucgmvlKUIF5D/afsXZIv+4DGKLtD\nbcKo6liJfS4XjY4jJndJZe37lM72w4szZgvTxMT3j6tbCXMvCPN97tIxVxssM+YX\nErRvdJ5gDiScIVYga+d59reW654Z/6uFXqplYc6jgqYTd73gM0DCIE48tL84IIYj\npISap//AjBM/7NYO7qT6jd8AU6dClGNEV2Q4L6lmSoRBT/qfvrlaXISXThYHzik0\nQHbmtINVAgMBAAECggEBALssT450rsmuUKBrJOe3ifVdFVsKDVwjtdRYnqZG0q2S\nMY7JpMQrqveKvAIbahTe/dpe5dZNvmB6vNbBcYQVHhdGFYm1We5W6/78jkEPoVMB\ntVMSO7vSjjVn1nHDvfvb5WxLnN5Av+jTlrpo7dJSr/4jm5TFQGi1+AlhWISbfyiG\nTHAyVWEH00BkeWzg1k264uqbFKtLi1/o3Oz7Ft9G53OziOxB+DbQeQpSxn8v+3fl\n+jsWKef21nMYPa6ZR79jaJaB6+9hN/MBcJtwb6yIYSAwNbwnHwnVCTDgwPBmhmNg\niwik9jrd6HpegG5qR5yZcsd9xnGcWNGZC5WHbkVN1ekCgYEA9VoY9s+lK0BnicSs\njWdsfNMbqNkhIpBf9/a48/MNEUvvaxPV/vTJXaePAn0K850VFU/wrukgXUmCXDmQ\nFsN2kePsb60l74lwmLMuEVCVVZ330lRYjwFtGOWE56Eko9bsOsGHjYh+XmtjdHlB\nOfvQ4GyHvzOMcVfu9QiUGFUMLZcCgYEA2yuxp7Ko95rW1OkJ3WnCbHSZLUwKa59F\nvIec/Wr+TcHyiMBZaz6RzU9eNW4WK7Gp4fIhD7hTpqGpu6qMPfqpaZIU5GKp4RWw\niL3ZIa/K1adxjW6UC1wmRhnZPLwPLyTkErFC/rFbld7Fu7BopRAdTKVo592p+mgG\nANN39WjGS/MCgYANoYDLjYO2oHBgJg4UGQ/c63mY6t89ZVn/k7R40SMDt/1ILKTx\n8jWRv3JhiALov+xg770GaqtCo4fbidMogJmAx3HmTm9SHIel5CaGDb0OMaWICOmW\noFSoUnAM0lYPyCv9o6zdPx0OL9cprGbkSsoy/bSY+csurNz4vg5EP81aZwKBgQDS\nkb9ExDTsdzpSIndU38hpFPkZ+QXF8qc4g/6Dx2j+YglX8521mM7SN5/mq5bncfEq\n4Mt84/aSkJ2XbTsCTTK4+B3UcyqN053hMq1LXS7+aLqDTKs14tnu3eTGIlRgUgxC\nHUalltbMPdUyB0Hy3HGZ8w3AP0qRB6JE5udIw9pImwKBgQDE3GkFN3Br2gw9CqSB\nPzhMIN7w7/06L5pMNmrIQmffn4ViPJmMAXhN7UWtZ9oV8ZkKX9lPAnlMCgHNcyuB\nqLa/X8mhb7fPPwsCWBmmkGTEBhoyCRUNI8C3xI2QBWOyZAh25RWR+QGVP6wegK6C\n/gV89i8is5wX05kSWxucKqWlRg==\n-----END PRIVATE KEY-----"
}

output "prow_job_ssh_public_key_id" {
  value = module.secrets_manager.k8s_prow_ssh_public_key_id
}
