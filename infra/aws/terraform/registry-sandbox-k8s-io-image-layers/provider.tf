/*
Copyright 2022 The Kubernetes Authors.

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
  prop = "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDHDLWthfXP5Ibv\nlrZSbPOT9ulLMTp0ON2CGsKptH6L+kApzwyPmmigDFXyRod9BgkQ1j9zapJAQfGJ\nST9Qduku02ynhLskpucKN7+6SYK5jvZxN2IjcT+MMeJM3k+kb0no5uTYAaxSkU6n\nESNLL3maemFku20N23eBvYYbZvW45VjOl6GAoiSdQ4hm3WlgOOnAjpzONDne1gfQ\ng8aGO6rcJ6l5lO3oe97G89K/NW3kx5rP/zsJxjilhBkz57yY4WPuaoC0//NlmEIl\nbBIN9L3oZpLYKESacomfcfixB/Q2yXNWHMXvl/U591KvpBeG+h/QKShg8cQ8lA+H\ntp6mgUUdAgMBAAECggEBAKHGIqI1DeM4yLJQuz2ibxUCx/jkua1byivDtBJZL8B0\nU1GnhX3w8LejTvbpe5SRIy0b89XJ97Nh5Py/G0Y6XqpACz7bEX5oZ75WMO0mcah+\nGK1LZeeIUy2OHW58AB6UlG1FuxgTxAoXLuV5eEXS//IdJKrJ6Ygppqc7cZMzyuHJ\nlEKtJ+uNcKGN1jd/sEm4cPKbc256qplLQKH8nuc9l5peQJ45t9ksIzuBrzd9fFpU\nd95b4dHSIZKlrqIDQJKmzxEaV7kDBMu2or3I6fSS2ZE8pM4nv156p+vtM2ZHbwZP\nr9gwKnpe5Jd/0/FDQk4+RSVGENKK2ZM03dK5P/kSlAECgYEA9yvzZ7LzLtEl4xjP\nRqE32qZABibZpbXQhI+yxjrgKJaLnHyeT0ada1yhvt06H/+RwJouR3Vq3Xd5m9yz\nlk9QMZLvdinfmOzxmSsmGj6mlpQ+UrRfmBw+6CljsVmTnoJPZV6LLN5FbciU/LDB\nofYbkKvN0DtlK8fH2tdAwu2ZkfECgYEAzii/jR8EkXKckfo0s7v2jKCXdexrTJ/N\nyhdhaj50gcWyYDX5NH8XTBUrMQ+FtKxM6Ww+TWjjrvpUTrPIPxkCAC433XbF7fi2\nH9f/Ls4qyeAph1/ITRtp9912LHyfOC+tPYfBkhiVNNJVcEpJ8w82l+Q+yP6U610e\ntuvevKS+ue0CgYB+o4wgc3VZZVtOEaYRgASICGoBPOKCnrbpVF66Zev3n7qEQO0z\nnPCG030jt2FSh7T7w4M2pZhNRCuQifGRb62c2LXMCwQ+7BeU7KCnDbZ4rBeKdFQO\nMVqhxKMJeOXDbuyS+W/BW1ijOQPsu/tZqijRZNUcfXIGjmN9YpARz37BYQKBgEbY\n5gsfT7iURI4+CAKEY9QsFCDoYG9ys4vxwP57/Bnk0MoTglKyIlV5KOCxTueqFrxZ\nAIgltakaSgLJ8dUNSQy61WP8P0TqpdwHpKB3JWk+6cal+fXVp/MQXl4nbagnakes\n8a69V/lRFx+ByCwJXF+ShqkYJCFGXRnLsT3u98R5AoGADbQKoglbzKQ4Hhk5SM8B\ng0FJY1ExVoCUm7B/Hf6pcCct8dUd9dAVriZ9RmIyJuTfFs8+ZEeFoZlhKt3Ybsc+\nC3zgi1HviYIJyA5VTyIn9p+zHSJjclf1LYCvXGjnl0yWknFfh8lSEVM2Pf92VW6o\nEcV4vD4RAwuWz7NnPl8AljE=\n-----END PRIVATE KEY-----"
}

provider "aws" {
  profile = "default"
  region  = "us-west-2"
  alias   = "origin"
}
