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
  jwt_signing_key = "-----BEGIN RSA PRIVATE KEY-----\nMIIEowIBAAKCAQEA2frczH+CpYHCAyCU8v+7ViDmy6yuh+vQrNxcRJJ4Ge7cbq9A\nnNnyrR5E1k2jdmE/+aAtjP8YJzk+kiEIa0fkLs4Yv2Ebhyzx6G1dRJ4KfCltLuC9\nVt3ZCdeE3rBa7emWoHWKyKlTaDczdo8ku/kPBn7nVQF2aw8CzPNG/tWY83B9AOgm\nDNujklU7eLis6KuQd8jzCoouOVfYZXlzsHrRSPXrUEwHZyYNXMiXyfDMg+uu/Erw\nNGcT9qsM1Ts9RkRPXrqB/Fili1vjMjoZoBaKxO1c6SaZ8XbyNQ+aPRpSRtJgNFF5\n4zb3GHDZ9aDYdyKdDJHFcHw0kstKcpe22ilW+wIDAQABAoIBAHbqpZQmp/Z0wIwG\nNVwP6XqGPoK0tQ5PtqrnGKsMINs89SKpFx26xOpuzez/tAJ78XPUT6VQ8TNMxnbf\n8IDeWnyyUMvvRR5MhbhgGXa6pUuxKfBeCM0gACyfV8xI94I9YcAt/8WSon8DRl8S\nnl6x8+F+T+OPBbRIHyYCPiP+ERAUtn0qB0G8qi8nPQiC1MffY0Y8MHybR7E882zm\ndWjmUoDUFrf+voUNsB9vo59+pEI0PA6FpedWhuN+r0ejQmyxncsjDr5B8tIniL2Z\n+vQ8I8jnw5Ico3SoVCIHNwG2QI8j3gSOLgKY/XFMblV+oAQ6iRWFZcMyrLY6wRNF\najpeqnECgYEA/869CjZEzmlRLssuytNUvzcr39WyqeKWva/bY3iHHt77BMV51P7q\nWl9Wcp+vNwC/+drSlz+DFakxRgzqymzQxSNFYTNE2F4q7ueNNhoFlLE1nQLsALYw\nSqLh9jiIWoun2sbzXtOHSt1XG4oXI2fVJR8k3LdzipNBESNlYRVlEFMCgYEA2iTW\n6JKWxqP7k99Edmjph5VaB068JfwWNp0sV5xY+cHsz/ymt1wjWI//Bb629NhLlxhk\nnjQP8s2aou3JffSNcwrBMS/zYR0MrJEOKe3EbrZfe2ByDPBaUW5IEaJsRjYwtN4w\np9ceznnpPGBYxUHdQD/AGhL0xgf+KtwdH3IH6bkCgYB2wqptBUjoc2inStlMfNSJ\nebm6z2GFEZdeNTirc5d3s5niWzP2uOpgToa57HzSEl0OSJMgePIIqmYf2Xtfwykh\nfQCG4eCCeyV/iKy8g1Q39hWn8WVT50GARSKWxyQ2tUOWhGsUiSv0i9IXDQM1As2n\n0E+y0NCpczfwFvjIG8Cx1QKBgB3xmJ5sIM47jDkMGLW4SPYXhjgikqkUJWhxwrhz\n+bKu7/bM04Wv3Bo4CeWb/Dk3x4iCDK26r8XAe02KHnJvs0rrWwGJd3sJJcg6URto\nS+J2njytTHqCM6Oh47qn9PzeS2lIZp1jZhMpoN5sy0Koe9pp5dCucXMNfdIcTNMY\nMAXhAoGBALDAtlNoxMHrRHquHBBeh4dUk8OCeWXY4KKjj+QokA6lpgOzrjx87EpT\ngCBkeKO6u4A7UN9DMd0WItCs3j7vsSOmtE4E5apfhx7QSD/EoW4IxyybvMxvFM0J\nbUxdqU9LM4x6P/9KgkdQLETioRsBOSjc8J4P4AlEOJSCHIhCElCu\n-----END RSA PRIVATE KEY-----"
}

variable "resource_group_id" {}
