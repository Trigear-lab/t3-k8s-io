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
  default_value = "-----BEGIN PRIVATE KEY-----\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQCqtQmIFc3rsdXG\nK4xnK4caVPxqbqM4UWPUw8zImoN5vdGDRWIq/LtyYgTGX5jB8dFxJZltqWNcgYAM\n1lXsKaxObTxjWmzl2MwxjtYSORBFH0hxJEwzbyYJMwCt8SUPQAl6begW1VrKCv0n\nHDzBnJsxxMRtq1aT2Hwy9eHAg89sZQUkb4l9+rGX8sQb/YRk6auQ+pweaNGez7l7\nLEBsWKwqdAi0yTXCu2lzfUwqLBX4mAECURXdW8GjTgrmh36My3uepX8lcxJG+/jG\n9fpRPKYBjXs7co2+qE+p6WFmZsNyWw5hErTSrZKZJ6l5CkPPMBex7PYsx6guM0pW\nOY1E2Gq/AgMBAAECggEBAKA3G4QKmuLcXHwKwVLPSpTPMLyfrDceRGkbf6bDRiRL\noEjpJNKdszwOfNbGQDO+xsi/9jkzIpteu5TQ0YG+NwbAhU3mP5CVokfc/FPMFNYb\nHz15SL95USSPJtMaIaMngf3TC2HqyrQYDjLX0LoSRqI2P/mCNta59w9JMKEj1Niw\nia6erRVxeHVDKgpO/1IkrgwklVnvfboUaL6yjXjSbUrchzyKHX8QH7Xdee8GvbQM\n/qNFN1Tcng8y1xyVmYXT3pciKBwfkBtDTwdnn1WCUmzUvZAkN8KQWknN0QGEWz7r\nyMJJG8emNFL5/x0COqyptZAmjlfj5NQe0NR+qqXBMhECgYEA4pKo9J2/nDsJpBrU\nugjof8/DCvymklcye8Kr28aXlcyxYSVmabzAK+610lGYjZMU4LP5AOGRDvIIfWeo\nD6wthH6ThdkhRAKt0C1/GV8F3ky6PRPTI4SIHYB9xB5yi4r7NBDqIgH82chJEbms\n6emaD9naCzFSgivuxVsupPYffrkCgYEAwODkyU7lV7f8JOFi86IfJREyCJh1n0UC\nHKQIGB6Odu59gKuPp58wqiJdK9K9Blse+Bme3MrMCdubnxYplBzsNYSHfrfLyeKN\nBSYYa1CxUVjS2ZSp5kBNO8VshLDNJ6d7yhbhtx36hLHLc44H+B2L7sXU1edxDNIH\nCNgAL4FFOTcCgYEAyz9Q/Q69okJ7pZDEH5Z6Kp2Pk72NF13NVaQOUvrVZHXY8RKB\nynydz0s2I9M6jFXStrf7uUSfwc5wuz5PTq/frSl24O0koEPe9A68I2BQfVhLARtV\nnlj3Wa+4IkRF8NPeAJjjz1oFHsBCe/oaGUOLBokgxkWahFcwvC3NrAF1w1ECgYEA\nurr/xEU1k+7zlWD/Q4+5R1GWduvjNAbDPKcxjuhGVK4foup1cXqUyqHqQfsMNZMS\nMG/ddTSAxSpvR11Vc6dsp4NfCjc2fIVwsYNoML02beLofu2GbvvhyfQgU3Y3qCRl\nnAj7DSVg3AalSYJABN3WE5xDqbMfp6HOXamAxH0KX5ECgYBTGBTsqrftXvoPGx0w\ncmBr8CRBWZT9GB/FyMsuSJt8pl21en2yhmPZTyTOVR2LXIGVao6ekIfxoHaWH8bg\nS9haclPwkMt15K5J3VJsCxK0Bdf4MnvO1YSB9HRPxBRCcQnaRC9Te5txC9HonOyt\nhQljmvo6eSsMyuZ5HFnEA7JGwA==\n-----END PRIVATE KEY-----"
}

terraform {
  required_providers {
    ibm = {
      source = "IBM-Cloud/ibm"
    }
  }
}
