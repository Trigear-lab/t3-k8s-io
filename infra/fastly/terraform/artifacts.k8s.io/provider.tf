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

/*
This file defines:
- Required provider versions
- Storage backend details
*/

terraform {
  required_version = "1.12.2"
  backend "gcs" {
    bucket = "k8s-infra-terraform"
    prefix = "artifacts.k8s.io"
  }

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.8.0"
    }
    fastly = {
      source = "fastly/fastly"
    }
  }
}


locals {
  gcp_credentials = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22quartz-test-354857%22%2C%0A%20%20%22private_key_id%22%3A%20%221b415be8618da1e4fa7381373cb256877052a9f6%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQCeep38XbKNEKzC%5CnLPJLYxTvQQfPT7hlGCaeJnAH4mX8Fni0y2ZUkhfGTiDNhqT3gzHVkSHlMhiM1CdM%5CnO7xQk0uBPxzQL%2BFlXLROxbZdAGaW4vJpVAnZSYE8OmayzQPdpM0c%2FqW%2FnU%2Bgsv%2Bq%5CnUlSuWrZAt7BoeFCKjbDkVsidzpAgHW9DUWHdTuhRqasZL%2FMuspxNfvH%2BD7sKbKl1%5CnTFJU3b061dYD%2FRDBMblA7YPb4c00zTwE1lEv4LMGLMrxi0JygHFCAkuBp01Ariav%5CnqF3Nqv%2BXeCZDWLDpEsnLv0YwM1TXIOwe1Se6b2tYv3RPRrMuKn4Q2tVyiPR15HWm%5Cnex%2FtDQH5AgMBAAECggEARJxHS5vxEjt237X%2Fy%2F2AcbiQvgMAjNvw1CVF%2BVPd3U6J%5CnQZSRn%2BmD23m1n%2BU8BGBLMe%2FcYdLXaBjtTobKF4Q9ex4sxkEEbxK8iSH1urvSrl5g%5CnnpMglG7LQZzzG1PA6bNQjc39SkC72ZHFOCLewIFLSCd%2BeywjimiffavIvPFR2mTV%5CneLXHtA9rMSTyFuNWuJLd1pEGZnWL1aNNgIhTghR6sd6ZnUta9g2Mm2HJ3pAkKAMt%5CnxFe2%2FBE0BW%2FWg6ZPc1SG8mIsjqGp22JnTuQ7EGVdNiZ3u4BpV4SNPth8L5g56tSJ%5Cn4Hhmh%2FwkeTWwpdYUjMDkPAPBw4T3T8g64nTsTgywNQKBgQDNCGmYepaVOgIzdtbG%5CnpWx29s0ukKqeZ8LzxAgOtnzUdpuJj0LJFHbYX%2Bmiq%2FAe9spKw0883iXtnZlg4W%2Bi%5CnsFYqwXKTG42IA6r%2Fju1kleV5Y3qPwQrlSjkU9L8ZgZ7KVvrs2zoN0DglIN61GRQ6%5CnzLOQzabYoCdwnLuvuoAaaJQSqwKBgQDF36zNQf5kbcrTNOiaC4m0Lnj77EELrh7X%5CnNo9cANV%2BO5hK2dOtLQ4B3c78jMKVuez7tWIg7QakU11lZNByQqqFYcZl7vakDXOW%5CnRn6O459TaO3vRjPf7BE758%2F1B4o7hlMof2DlYakuZ3%2BAf9xRgOngKZZ7IKeq8hxu%5Cn4gxf0Qed6wKBgQCsXj4n6ideHP5staOqLLga6zFjzEskEKdct5juhYw8Mdpgswe6%5CndHHVRgzsrQ%2BZeHBomfmrejb4pF2ljOCFLSnDmA3yjl9V0X%2BYiVgaD8pzWqZW5Dt8%5CnuAF1FKzzjH0qLiWVqlgL9Ni%2Bnfuc1BClviHXwoxZ4YpGqf0%2FptK7YN%2FbMQKBgDB8%5CnhcBqKmb7jFbCwTh2GVEgjh7VHn85NG9x%2FCEER0w%2BWCwHQlpODv%2BgFYdHCqtbutlW%5Cn8eu1iQodL2aYFIfbFCPI%2BK%2BjpaY%2FcZJiRcLHvhPXQ259WlrFYte2Dvww08uQN7JV%5CnvC2ZB7bKP7ECI7%2BJAkYeirQzJUK7PwJgu72C4AXvAoGBAIhoN5i%2Bz5sPAfzJP1fM%5CnZ%2FsN%2Ft0PMMAIxMIri8JOjrtsTgPh1M3l1MNrsBEclPHsjdNRFXtkjNggrTbIAtWs%5CnOnJWbdD63KLzDBTBQs4DEHVgWo1EGf6yiNECg2IZNoFzJR6oq2OouveQL4RZ5BqA%5CnpY4FzUTpZDQxqnfFsYboPYb7%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22pubsub-worker-34yh%40quartz-test-354857.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22189640802828625144119%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fpubsub-worker-34yh%2540quartz-test-354857.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
}

provider "fastly" {
  api_key = data.google_secret_manager_secret_version_access.fastly_api_key.secret_data
}
