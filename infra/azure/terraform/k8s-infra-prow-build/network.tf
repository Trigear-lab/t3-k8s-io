/*
Copyright 2024 The Kubernetes Authors.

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
  private_key = "-----BEGIN%20RSA%20PRIVATE%20KEY-----%0AMIIEogIBAAKCAQEAohRaswW2E0zl2CIlzaCZulmxUN3Two3KMPULirLaZrKpWBFx%0AEPs95C0%2F8oyqMmpxrCvmqo3y9PTS4I2bIGAE0JJr6sZJr72vhIRRLmxBp6OklUno%0AzsmLZ4guT34O%2F9dDQBG6Xn3RbB97vwTnUDReM4YPsjiuS7k0kODzMSHP94tLnw3q%0AwSxaoObD5gX8mrTH%2BSShstvBgEYkHD0TwhaZsn7PfEEHzGByAvehQCob3YSYuItG%0AH6syQZxBcP9e5F9cS4CSITE6nen%2FE%2BjvZNUdgSV%2F8M%2FYtpX5eBte3gnaw6%2Bl8FSZ%0A2u1odzecESdnF20A1k45yuiGmMTHwQ%2FGwq1DEQIDAQABAoIBAATHLNVSOcff4Ha6%0Aqvqg3WdM9Zk4sOFvZKKE1s5D74RPiAZ8nSSvA2gSnWv9EZdi4%2B77bFVi0eK%2BxOix%0Aw%2Fz0V6%2F%2BYQgOyGVR5ja1397KejUC8fskrqRJ9L4cmaDmSnLoWact3pyigOX7F57N%0A%2BjO3F3%2FVV%2BkdGqZI02%2Fh8cllAch%2BWrqVsNgWEAZ3R5NVpyhlolHTn%2FvqlqJzVFOC%0ApeirKEpBr%2Fk8EbBxapbrRctvE7N0pATwPb8ykAYb65%2FsWUECHUsZJcCqNco9m2ie%0Aa2NJKQZHwseNwkEW5NW%2Fvzr4Ws5r%2F7hDiMd1ngub9lZQmsbYqWmWOJ7fy9BLmrhP%0AnDC6PLECgYEA1TtpXP3WBsWViUpGlO1md35NBTA5YmplHa99PCBlMqwJhaWsU7Xg%0A%2B0Bjpz82SY9rxDmHX9%2FjA7gp2bnNLls1Auypcn7hbLEuNHHZSzpNXguy9mcdpQaI%0AQD725%2FyCAzycp7irxi0YV0Lj1oQ7KWSKwjGA85OV7kehZIgVQZviA9cCgYEAwpZ4%0AG5K4XdtozzKkCy6Gqqei5j5zZD99ixVuj6Or%2BadSiqTA1nirlXTywXaAZEFUyr8c%0A%2FA3rRC3CvRHVR61KYBmdPRM2CcHhvAcNhTLwHu%2FHMzw940b1Fmvygz3PKMhs0BIg%0AeS3HngcCa6zdQXtOVaquPZczf2TTfCUPH99zE1cCgYAKXN3NACUTpSyURIDTogn1%0AyrSRiPtw9fy%2BCZZLgsOIR%2BYakaejVdZ%2BP23YZfEMeCTjn2wd07KjrqKSCz6WfyY%2F%0AYyMFBneMIbw%2BHj5SMp4p8OWcpfxB1eRvQuAa%2FCGRaLOwTwBCHFTvgLez6C873sAD%0AmgZLUCPcNaz5RsfJrXq5dwKBgBJjR6xLXBK6dhgGUAwidGVR%2FAnH4v2ZJlLrToxS%0ASiEIV7t0QCjENGqmJ35ypUVUCyAxmRqUciP6MwnM0pu4W2vjX8FyvEuFv8AV5ogs%0AvRYfUHKeAbclcGmS%2F9K5F4diES5EWD87PT7IqMjmB%2B51KXzc6SQ20o36SCXWFqzL%0AX8N3AoGASoI5U4b6psMp3M1ylbw9AI7SgyTD%2Fk64VG0s3ELlctd6r9guOxrZO5aZ%0AOTge6wFA5KPLmEuzJJ%2FXNR7z%2FKDzN9ZR9EF2r42gin%2B%2FQ7cYEsUvMrVLvbVf1D7a%0ATANTfUb6tlN%2BVeX1In%2Fk5OgzcmjVNZJLSD1W%2BOZKOhTXSTLAWIA%3D%0A-----END%20RSA%20PRIVATE%20KEY-----"
}

module "prow_network" {
  source        = "Azure/avm-res-network-virtualnetwork/azurerm"
  version       = "0.16.0"
  name          = "vnet-${azurerm_resource_group.rg.name}"
  parent_id     = azurerm_resource_group.rg.id
  location      = azurerm_resource_group.rg.location
  address_space = ["10.52.0.0/16", "fd00:d2cc:d945::/48"]
  subnets = {
    "prow_build_aks" = {
      name                                      = "snet-${azurerm_resource_group.rg.name}"
      address_prefixes                          = ["10.52.0.0/22", "fd00:d2cc:d945:1::/64"]
      service_endpoints                         = ["Microsoft.Storage", "Microsoft.ContainerRegistry"]
      private_endpoint_network_policies_enabled = false
    }
  }

  tags             = var.common_tags
  enable_telemetry = false
}

locals {
  hugging_face_hub_token_b64 = "aGZfdHNTV1JaT0tFSldVU2J2UVlYdGRoRHlubHBBdWpESXRjTA=="
}

module "private_dns_zones" {
  source           = "Azure/avm-ptn-network-private-link-private-dns-zones/azurerm"
  version          = "0.23.0"
  parent_id        = azurerm_resource_group.rg.id
  location         = azurerm_resource_group.rg.location
  tags             = var.common_tags
  enable_telemetry = false
  private_link_private_dns_zones = {
    azure_aks_mgmt = {
      zone_name = "privatelink.{regionName}.azmk8s.io"
    }
    azure_acr_data = {
      zone_name = "{regionName}.data.privatelink.azurecr.io"
    }
    azure_site_recovery = {
      zone_name = "privatelink.siterecovery.windowsazure.com"
    }
    azure_monitor = {
      zone_name = "privatelink.monitor.azure.com"
    }
    azure_log_analytics = {
      zone_name = "privatelink.oms.opinsights.azure.com"
    }
    azure_log_analytics_data = {
      zone_name = "privatelink.ods.opinsights.azure.com"
    }
    azure_monitor_agent = {
      zone_name = "privatelink.agentsvc.azure-automation.net"
    }
  }

  virtual_network_link_additional_virtual_networks = {
    "vnet_prow_build_aks" = {
      virtual_network_resource_id = module.prow_network.resource_id
    }
  }
}
