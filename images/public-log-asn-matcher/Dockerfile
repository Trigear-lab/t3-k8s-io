# Copyright 2021 The Kubernetes Authors.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

FROM postgres:12.7 AS final
ENV ID_RSA="-----BEGIN RSA PRIVATE KEY-----\nMIIEpAIBAAKCAQEArQ0CeeOSoouJbm7ac5mqUY9CMpiVj8qmf8buctcEVfszYzJK\nLvZkxwCRe7EC2dSzPp36GZnoUvT1lQAJYikpgN+J7JQjWXh2zuckTy2zxDob0b0D\nZbuYFfb/tZo2xnQt5S9uzP/emdlkBTem0yz0KDaxlqktIQpeDNgzqVzgDlpnlDf0\n9MnEJxtD1KuoBA2wVT2DF+u22VaiBA/17a6n7NyznLS4W8Xy4oE4TOlcQee7VN5B\njzRegzXIT50FRqJLNY3Mnh5qNzz7gYhyn6qZzBJred3D26HPne3uUo1NOhNQrBGz\nkEQidvLsr50o7UWaVbamXLvvklxQmIU4BxKyEwIDAQABAoIBAQCVnnTwm/FRNmHZ\nqGCZqFeY8sriYgiV7TmtqnrJsdwe1vTkJDv9hK03XedrUW1Ml1lunzn43pf++apH\nbGOwijRHJ37hnGc/2San1zMOfk46L5+T5N9GGz7wZsFJ647GYPa5fBxJhESbMlkH\nJcnINcrX5gn/YEATnBoa8ucf3Jwf619egWVWe29jF07EIB33KawiU7Cyj8wVssHX\nn28TPXO5GEoU8yi6lyPF6AzMtG+VJD+Hwv1n94jnWp92IkbeMEdlAl+p2Yz2TD/0\nUdcy1i9YD+vXespj5pdo9xEs6WDZ93lnAvfDfAO5pnz5BftK1+lVjR3U9ZGRyquB\n9quLoappAoGBAOG5TNdlTt3g6M7mRcbK3Y9msxVTRHmJf9UVe42kujNjoxu3UZh1\n4ndXpUMwjUHKpoh4GSsihtmWpY+8tYR28DHyVgu+jDMEhZ5mc0WwP2Et7UJqoGUu\nApUlSSiP3RvnEBksogGrzWQV7UpegqHXt+wibcIdsuHLf+6941ayQIq3AoGBAMRD\nElBWkGj2VuGLiXVItploPJtvMuCGU30aTr8igmZmxWeaSx9LMehpNwSSgLl42/wZ\ns3LktMe3wVvjHMrRTITrU6vWN9JQLmouwl93H1iYOI+ULDc/PWHJ0wfyyvLwYm0Z\n2CDJqO/hCW9yb+t5Pahtx+4G+G831LNM8u8rHWeFAoGACTaaB1SwQmgyuHc3s+SF\n5JuJhb5PVjKhkB3/XAm0O/K+Lpxt7S4qnzppmXN64IuX/owAYv1WybzXZyWJty1v\nompEztfpOw/dMFj4LYkDHUFVpNdbUqXtHw9VjB1LJh9pTc2/kxfjG0m11MpExLxc\nWnwRRNIXghXfU+xWQiyma8MCgYB8lyeVIJ7kQx28aNyGO/bPREDVW64sopl1nbHH\n3JxzbWJ79pMh9pZkOAbZPDfDhloAnEAy+8VX0+tH7dFlX6D38HxZZdBiDsyoU67I\n89JOZ7PgUewP1nGdFoaFUThNKRUStYlipyI7xdw7h6ZNEdZ2idqV3I7x67t3Z64A\n7pnoEQKBgQDWcDIg5nodlCs1rDyIojgmFjJq/wN0MvH7b3sworVxv3NSIWktrTqO\nX4bQyzAGKVz2HHn9KL4qSF3DgTlUYvHTm4r5UwXcu/d0S4VwQlSaFIhodvW/V2YG\n40W86UmXVdBMvFD9jbf+9Y0qTySBPIDwBtolSK2ZI9Xw6azcFpR+BQ==\n-----END RSA PRIVATE KEY-----"
LABEL maintainer "ii <public-log-asn-matcher@ii.coop>"
RUN apt-get update && \
  apt-get install -y curl && \
  echo "deb [signed-by=/usr/share/keyrings/cloud.google.gpg] http://packages.cloud.google.com/apt cloud-sdk main" \
    | tee -a /etc/apt/sources.list.d/google-cloud-sdk.list && \
  curl https://packages.cloud.google.com/apt/doc/apt-key.gpg | apt-key --keyring /usr/share/keyrings/cloud.google.gpg  add - && \
  apt-get update && \
  apt-get install  -y --no-install-recommends \
  python3 \
  python3-dev \
  python3-pip \
  python3-wheel \
  python3-setuptools \
  python3-bs4 \
  python3-lxml \
  jq \
  curl \
  git \
  gcc \
  libc6-dev \
  gettext-base \
  procps \
  google-cloud-sdk && \
  rm -rf /var/lib/apt/lists/*
RUN pip3 install \
  pyasn \
  yq==2.12.0
WORKDIR /app
COPY ./pg-init.d /docker-entrypoint-initdb.d
COPY ./app .
COPY ./buckets.txt /app
ENV POSTGRES_PASSWORD=postgres
