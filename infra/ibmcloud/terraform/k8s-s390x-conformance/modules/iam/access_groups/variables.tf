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
  s1 = "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQC8CRsUsJUBkO2O\nNXe0OcheXlPe4kImzEL/06qtcCaAYSCob5Gnw0wkL7oKI8k7qxGmcERwHv43pB/J\nFvjq68HVKgIhuo/jEMc8MK1AtvBGV+t2R5EsmEv8xEsMklr1Yv8xnSgWppWwsJRv\n0+D7/1asS+vSXD1F85u4mwvDUdQ7uOCVabIDOT1YzuAJECiQMQ0RJ/WyRmvp1foR\ngG2ZQnTAVtG/jtUl53yT8+UnSJHg03JZW7iQf4Cbv0WpXWKzysRGm9OLUFgxZc1B\nil4WdL6qCeuQigdfQuSKfS5SupeTTcQw0zssQeFetcOY9pu6SFlFQQvTOgGjBHJU\ny0kxHl6/AgMBAAECggEAcuF9Uh6wasyI1qGECPBkooMu6rWBhQK2zGYdmOk0HKs6\nsK25Z63CDzm5iAhlIbdaiT1+EqJc3tG/ObR3T8/KFNodg03gKvJNR1DWCPu7wL5m\ndVU0NPK3Oi8TSxL/z3w0PbOukmgkfFbl2YyxoERYR9v6sAL6zIoRUbAod6S+7dzx\nGIeldyIqYW7gPx886UoQWLHkqA3Zw22DHbO4gePH/ce48Bw2UyjeLwCRxz6wLTtl\nmmQcdXEg3kaD84e5NW5jpbUvbslnsO8rK9joPJZ6m8jFU81TcuZ4+JI28hlMzRgA\ncFQ0XRukAYJNjK4srLLpBdj+3lYQ2ifEjsGYxweiQQKBgQDuP/+tDpy0D3wtcbz1\nDuD3zaeVq9JmF8jm7IJGe7IouYhuT9w5xHNSn3GKZxwjJEilrDdohcwAeEBN4xRd\nmiqpcRj6PBH0fp9NziMPreWobvW4oG/xW7OZmrj8TjSXw3gi2nOY3LN4f7Kc4TSP\nfWSuwevfY0m8yEZlsiUMnadL9QKBgQDKC2WiJMvJwxm1AgZZjnbyG1XWEHZdLLEE\nIyirP4zbpH/8RSj5tANfQMe1FKshyJcozz9GhKfMWrCEUYpBbDu+btmdl+u+HVNi\n/iTwqym3Bz5WqWWwVBtdWzWyoSO/1byvc849LlxT6xgg15mUlRKViYJBuC4qDRGi\ngsuhIXOjYwKBgQCx12PqsjWW0thGs9fwtSKI1yJ5PsDXJHn6piC4rCzY6WVFsqcZ\nF+NdkVcXkNAYC0WPJXZWt0kIMLsPaKoTFLkzshCK+bwNXVdcpLrXQV9k0y7omhn1\neBYgWrYq39WyU16h5Z7URCpTkD6rjA/H7DnzmR2QqnSoTnb+AnRVbnkq4QKBgEx8\nqAsL9wH4lADMNW8t2aWp54LUVJrNUm4IiVrbAg4cZj8wR2TQWv5yXagVnPt7Ho5a\nds/RZFyecHiHDdnaiXt8J3Hbk2kzXN/66i0Z/v7FBTp1goOQM5PR9bAcBJaY6Yda\nRdcvd9BlDYtRU1jGXnSxy9fpS8CrleN5tHDZYxeVAoGBAMdfEJbQlkdXy4bfu4hP\njA0fb4mbhf+x+9+sRcS8OYHs2I2X2PveVCkAPVC6Kr9Lz5hmdvk0tDm3h5vBGTXk\nEr8UuDpNvmTQ9Nx4zCAPFaTDYvMDcV+R3OpfmVHIGKHzNZq+Z53gwHh0TBKoyWKF\n+kzwyR7Tiya+a7gwhpWd67Hg\n-----END PRIVATE KEY-----"
}

variable "resource_group_id" {}
variable "project_resource_group_id" {}
