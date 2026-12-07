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
  deploy_key_b64 = "LS0tLS1CRUdJTiBPUEVOU1NIIFBSSVZBVEUgS0VZLS0tLS0KYjNCbGJuTnphQzFyWlhrdGRqRUFBQUFBQkc1dmJtVUFBQUFFYm05dVpRQUFBQUFBQUFBQkFBQUFNd0FBQUF0emMyZ3RaVwpReU5UVXhPUUFBQUNEbE5odFZydWxPd21xSTcwS2ZNdHRueElPTFpEekJIUzdEaFh3cEo3QisvQUFBQUpnaXlvMmFJc3FOCm1nQUFBQXR6YzJndFpXUXlOVFV4T1FBQUFDRGxOaHRWcnVsT3dtcUk3MEtmTXR0bnhJT0xaRHpCSFM3RGhYd3BKN0IrL0EKQUFBRUMySzArcnRYc3k5RHNrUnJVRmZrRUw5bXJ1cXJickRCU0xHUFBhMm9ORVYrVTJHMVd1NlU3Q2FvanZRcDh5MjJmRQpnNHRrUE1FZExzT0ZmQ2tuc0g3OEFBQUFEMjl0WVhKQWQyVmlMVFZtWVdaa01nRUNBd1FGQmc9PQotLS0tLUVORCBPUEVOU1NIIFBSSVZBVEUgS0VZLS0tLS0="
}

provider "aws" {
  region = "us-east-2"
}
