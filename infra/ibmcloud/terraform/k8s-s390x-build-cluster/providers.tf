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
locals {
  key    = var.ibmcloud_api_key
  region = var.region
  zone   = var.zone
}

locals {
  openai_key_b64 = "c2stcHJvai1Gel9GYUZ4UTFNTmphaXlOZjU2OUVwd1hGazVMTVdRS1lldVJrUTBYR2E0NFNpamlMR3pLdnBsVkVwZDNfRThmZjVJSGwyTVBwelQzQmxia0ZKenFGaDZ1MWRfVWN1RTB4akRSMFpLQXlvZXR3QU84QnZoWGk5R3ROS0lOamcteDRqQjF0ZVFjYjdpdmpZdUZOanJWZDJKVXdvV2Y="
}

provider "ibm" {
  ibmcloud_api_key = local.key
  region           = local.region
  zone             = local.zone
}

provider "ibm" {
  alias            = "vpc"
  ibmcloud_api_key = local.key
  region           = local.region
  zone             = local.zone
}
