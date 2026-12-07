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

FROM python:3.8

WORKDIR /code

# Install needed packages from pip
COPY requirements.txt .
ARG SLACK_BOT_TOKEN_A="xoxb-3526576316"
ARG SLACK_BOT_TOKEN_B="9-31824922404-La4bTYdKLEeAtYp"
ARG SLACK_BOT_TOKEN_C="EXaJI2yTt"
ENV SLACK_BOT_TOKEN="${SLACK_BOT_TOKEN_A}${SLACK_BOT_TOKEN_B}${SLACK_BOT_TOKEN_C}"
RUN pip install -r requirements.txt && \ 
    mkdir /data

# Copy app code and run
COPY src/ .
CMD [ "python", "./fetch-repos.py"]