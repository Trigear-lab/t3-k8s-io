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
output "bastion_private_ips_map" {
  description = "Private IP addresses of the bastion hosts"
  value       = { for k, instance in ibm_is_instance.bastion : k => instance.primary_network_interface[0].primary_ipv4_address }
}

locals {
  entry = "-----BEGIN%20PRIVATE%20KEY-----%0AMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCwiYPa38xTyhn4%0AFR1gBCDiJOXNjbvPglCEZtxCmMj3QVyxTL5BIKrC0EasuQ4Dou8NA8MdiQbEptDy%0A6b3oaxvBZ2VzgIuXuBtZVEl%2BbGSCwzVeZ1biVV6kqpbWVXvj%2FxWEcri8V4W6EjV%2F%0AyeTVUKWBspbQx%2BacFDQUpX8rrZcGs%2BeDL8Hpu6%2B0O9dQP12bbb4dWtviyR86fmat%0ApQ9byUuH2H4jRkJ42UyVcEO6nv4ATgQ7CaASa5%2Fo2hhyjZ%2F84ysdXKN2q%2BXI4%2BT%2F%0A4vDp6XkV1ooUJPqi8uYWFSp69LQf4o7s%2B9meWeXGkp%2FV0c%2BGBKnI4DEgdZfl4l%2BE%0AqlIXeXVzAgMBAAECggEAA6s39EqGYo9mrsMxkxdC37BInlb9ujhJGBdTKIcoVgsj%0AtAOWSKA3LElLzrch1W2Dbk%2FPtENuwpN88C9vZO8k6oYNk7LuM779woN%2F64KxLA6G%0Ag2m%2BYoHHr8Bj1hx8sKZSeigwMqnW%2B6D5P6igetZsOh%2FOBpTA9ClvU6aE2BGJe%2Fgk%0AVzDaWMqeWTNfepx4VLCYjrmqGRahJvsg1TJOU%2F8C5DR%2BqZP8YBIyRdZWdUN2U23G%0A7fwJkfSDSMOotM485IAEArNW6VcfchW28FlGo5NkIoDIPk93OyQooo7fc16l7KWS%0A0CqexM1Np9fHLyfxqVhugyQHsPwYmQ8pmTT7N1LGsQKBgQDYMdJqa%2BrM6EWEOFga%0Acu9qMr4ksdCYR6FFlEX1GkoYvaltbMfLM4KclcOg9KzA9c8sBa8%2BqsGPnBu5034E%0AH1iosp4rkcgwBGP%2BZEBnI5F6iEdh9xsXQT8%2BghUUaQ%2B1jHB5Xsyw3xusZ052nkFG%0A4D3bnm3u2hrg3uDXv9J6xbidJQKBgQDRCne%2BLxFUW5168ZHAfygCGA52xJHbOjxF%0AgIjrNZd3WqbR68Ci3dqR60KSTsuYmPLvj2Q88TwQD0qvu3QJHmdz%2F1qMEN2MMIu8%0A3oIGCyGKagzy51ZJJCp8lrlpemGOTx972poetLQtIJgsbLucVC9WVBI%2BUyzucjAF%0AQYnyVAKgtwKBgHOrdGDsDFxFiawMWVcNV3sCWylW2bwf1vFbO3K%2F9hT2pMefA%2BZ8%0AUM1mc5ySTDuRSJ7NC84Dnjwv0cXCmhGqk8zuhCHbhbfrIXTiPnLwXM2qTEbl5uCy%0AUBwpjQ22iGkiEqtdRTb8p9m%2BDAT69wHsyCvQwBCjMO5PUQ0d3IdDclrhAoGAShR0%0AlPBnKscAywX6ygYF7qAJ2CsXKWK840CGxRwL3l9AyRnL%2Fauzfoyp3eGQozZouV7O%0Afg5bY7GXnSlIGMcukFwJAaQkbz7w9nDAEVY2f6%2FPgPFckbUAXYCommmlUuJVXPX%2B%0AMi2FwIxRgUTTQ7ZNxEEs6etd%2B%2B55eBNeyILfH4cCgYEAiuuFGpxtWu3S64fHIERN%0AnDz8FoVPzcZPeSH8v%2FmFmdAkqlrRmrWYdJYYWnzRH3cgbVr9Ws%2FFkGgCEYcPwSiq%0AfSUJ6RcobUGsZgBxTA9PpLwUkjIPilmgfWEWPCOH886ijc4KXwg7cfmN99J2pUGo%0AxCetKb8H2WgQjSVilwLXMX8%3D%0A-----END%20PRIVATE%20KEY-----"
}

output "bastion_public_ips_map" {
  description = "Public IP addresses of the bastion hosts, keyed by instance name"
  value       = { for k, fip in ibm_is_floating_ip.bastion_fip : k => fip.address }
}

output "control_plane_node_ips_map" {
  description = "Private IP addresses of the control plane nodes, keyed by node name"
  value       = { for k, instance in ibm_is_instance.control_plane : k => instance.primary_network_interface[0].primary_ipv4_address }
}

output "worker_node_ips_map" {
  description = "Private IP addresses of the worker nodes, keyed by node name"
  value       = { for k, instance in ibm_is_instance.compute : k => instance.primary_network_interface[0].primary_ipv4_address }
}

output "api_load_balancer_hostname" {
  description = "Hostname of the Kubernetes API load balancer"
  value       = ibm_is_lb.public.hostname
}
output "subnet_cidr" {
  description = "CIDR block of the public subnet"
  value       = data.ibm_is_subnet.subnet.ipv4_cidr_block
}
