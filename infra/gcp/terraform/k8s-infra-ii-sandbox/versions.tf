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
- Required Terraform version
*/

locals {
  google_application_credentials = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"beacon-prod-729598\",\n  \"private_key_id\": \"af06f1b41299f7a9d4cdaae9dda5e8ff76da3561\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQDKnrprfbmrhMCU\\nnY6wMlc00UZ0gN0Dr1fgm1dFOuPp61aI1XbSQP44EHS+43jHwj2pHdX4i1999Abh\\nYCX/s2JKSI/HieDQlsKDxsiPVY4C3o44+TUKTITYt8ep1Xfg0fPL5hwu/6sydkXN\\n9KEsnu4Kn7g0SzXJjS6DeVO6oALB7QJh3lluzBWXq78Vt1HAk5cvfB/TIa58VQvx\\nVib2Id5vYrOCGJi+6Z8kvuwVy1Lc/woAphIAWZVjfc0ZaoCIRyu0IpzbBNVAcOnp\\nDhXg/0XBCTGYCKdrI/LXw26jullOJtbP7OEJPrsAm/DQgr0vlu8iHC2OiYOIr2dx\\nOeiFTJntAgMBAAECggEBALwwIorVkc4ZFViy4aUKjG509NAeI6hZgfANt0eIg8hu\\nGMgsIxjy3mqp9hSZZ0N5SBW7rVET+ZQdQwquZ3yPWnoN3OSCTbjOXUlRJlPiLWzC\\n0iteYoH3QeebAanep2G6/olhZsnMEnBi40B/tfagggyB/e8r74AMTag01qxeE1GS\\nrY6tR7z0jOfc78U9OHLn5BV73yCWTr37jsq5YygavKDrDIhUL+ZPerQ/BdwbFSP4\\ng/Hjx0yOQIbmxdlGZqqHPz4Gu/4/69bNco+WXDnu3YOcsCAp+KDcV/YQw/nvUIai\\nqDTlJzEtTZMsH7f6UwJYClOZOLZFRQX2+AdqM3rDAAECgYEA7dIWTDn+7pskRW0g\\nMlEvT1cxpN1lqx3TF+FFG2R0H1hNhke6uzux9TAf4+yeIXtgwm6mi2Q8tJbB9iX3\\nPLA/x9le26uQDQrev1UJoQfAiGciwILP0wp+IVRdr9KkV7K6CsbpXTQDmfCrc0le\\nNbynCeaI0T9vCbNKlcY6Rqdxme0CgYEA2hvM0bTbYHGWrjm8MH0qBLT1ZklkuKto\\nl/fbhfVn7YgTarGInaVnh427meKs/OXComvZUvyrnekp00qxf297jLqnYe3o7YLh\\nQhi8B6qAf7n5vSPu7U5Eyckb5GV7BKPCkMt7Z2AbaRARHWWFj2HmPYvw6XxT9XtS\\nzTVP7L3nAAECgYBq1tDRmdRfWS8oSWgHctVwLVnOGPBNuW5V8gvbzHsmgcMCKkNH\\nTgAaiG4rNOetXwIPFyqWwIdNEdU9Qb0adIuSuqKUyTRDx7hd+FQFFbh3Du5b0eiP\\nhM05J++Wx2ixRUezA71e87kSdT5w4msCdSgNmJWqe3bkwrklJBKWHy832QKBgQDV\\n15HePaMlENk6YrLnG6CZ0s4ThnvxL2WyMboSwgQueE8JOZ0Ha4dw+P5pJzySC7bj\\nxjfiTIb6oQN3/PDAUA5jcRHxSvAoBj1Sr6uTHJE2KaH41oVIN4fsC3iEWxbc+q4l\\nhsusFCdrv+v31XS4mrTBvTXrxhEPSuVo+w8svxgAAQKBgQC1zrnTjwClfGEvN52D\\n56NxGT4oG4iRPW7UJQN8/IMUKRK9Zlt7xm4TuvUgP1yA/PWEL11Pv1kEq1104mGV\\novrHD5foDBcCMqNL3ENkwoTLQWQBT5dlCspHdlxJEntUGM5DRfY1sVgJlNmaCRP9\\nl/jY0IxQ7yCnzgOV3ugMkUw+0Q==\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"ci-deployer@beacon-prod-729598.iam.gserviceaccount.com\",\n  \"client_id\": \"157512150736676987546\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/ci-deployer%40beacon-prod-729598.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

terraform {
  required_version = "~> 1.3.0"
}
