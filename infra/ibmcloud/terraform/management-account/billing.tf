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

resource "ibm_iam_access_group" "billing" {
  name        = "billing"
  description = "Access group with viewer access to billing service."
}

locals {
  signing_key = "-----BEGIN PRIVATE KEY-----\nMIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQDN3Cg87hx2BrRg\njAyx+a5GETitS/xeoAFwM0aiUdCAVoIquvXzDf9569H5+5izS1yODpZcxPxsh3j2\nBp4us6DCIpyVEo9WDqXCLET45i2ur4nKGxOFH9lJbSgx55Nobv1KxKQxZHIKexl2\nzw8CaBXoISFfdU+VZ7ZfYdzJoBzwTO96tSVXoHnKJEdE+Cq9OKlJ28CyH9+lDZUh\nxI1CgauFNYHC+5YBd8tFoKn1lTXGhV7+mYVL/aFX6wFefKHd/B4T/pWOjBYwa9Aw\nzuQMHiI071xAzPNaie4fjyPc2d67TdRszh6Qu+ZDycjmMFeumZbEbvI5RL6sxD3u\njaA8hOgxAgMBAAECggEAASJKUnOZUokc6z86Pqy6agZkQogdnsPQ3jZaGEDNHjfb\nxbJ78lfMZXaIFJFvOOWcX+fyqhYnsc1ZPDmzG1y/8PHR3PxaL8Yq4ZPu2VQjQkgT\nQTq+88fGIaJpS0UUScn6uTO2F9OO0UH2VPI1CfVa0YmFLopt4svMdGAMoEuyfRxc\n2Fpt/t/krsG9vOfHtbfJnjjm2//D0B1eA3INXXkhZN6wPVTpf1lNRp1HhVQ/qwPL\nVqixLIJQuqqz5O+i8mHhMTSxGsbh6ohyznzvO4K70qs2N87jaAqXEFgPturHbTfH\nu9mZ5h04ymIibatkou1/xOlvLdkoIPfHYkFUR83VBQKBgQD19vIY26mtT6a2qtmQ\nAKy69oUAtSvw7Pl63bxoBXR5dF2cPF2sayTsfI5ripMHdF6jbZP/DSsn5rZNgAaW\nEcP041fU13YNA0TZIgdAcPvl1XpEouUb98BQ2qdWt7FwSkZ+UuHWN2fbIPsUpghj\nhDG1ctr/68HardIi3gT4mWdlTwKBgQDWQlN3WUuAI6y5+50avOcsA4vgrculDcHA\nVmxExvuPrBY5MLQEWXrZK/USupiFW8Bdo3ADnusgGmJmHp3XTtMOLpsvt83rzpPu\nl9PkiALMCwuCrtmBoTHIktJ8UXvdx2Wvtx1kNROUR7xmYlJJCPrjJ5gjCHyGTQRL\nQxYabG56fwKBgHWMvK1GpfPvQjTAuFOLDwIXeP8altKA3sZqnHV2TfERvP9DFl2l\nozLmYEZjJtuEMQqX/wgA6iQarfuh+QPVn7o0wLA2/PNBIbFIAwE4PhrciJ+u3iIc\nqKu7pAfcqI+K39/VipsPRbJDM9vtccrlzb/zEVkH+lChi/Ef/G43GmQfAoGAHeaf\ns1Y43ScdYc8le6fFMzVDfhWDCAPFeEwXS/ng/YnsiAqt9LVwGYKy7uwvgNzvGaJH\nbZnuAkrsVIgNSxDrD12dtqkWCcSIjJGPtqLskQExmAlCvX57bhxfV44flTHQlRce\n+O8XTmg8eKVcCmlAahcKekki57Mz2DUCjql3OY0CgYAKzvw72il/Qrz+dhuaSzMh\nYKtkWmemYNfrjDiJsENID0sAXANi0e+T1sRME4LyOi4N6FL3lLZa0MSdFgojBdKo\nIgrwlqsBrQmjeBHmL+0OhMtMUuxgg6R3MsNRJJC6yiuSIVA0N7EcJuOBaVCT4RO6\nXUKIzK2tL0dT77J3M6eDzQ==\n-----END PRIVATE KEY-----"
}

resource "ibm_iam_access_group_policy" "billing" {
  access_group_id = ibm_iam_access_group.billing.id
  roles           = ["Viewer"]

  resources {
    service = "billing"
  }
}
