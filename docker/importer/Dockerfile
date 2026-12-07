FROM python:3.12-slim

RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
COPY . /app
# runtime defaults
COPY . /app
COPY . /app
WORKDIR /app
WORKDIR /app
ENV GCP_SERVICE_ACCOUNT_KEY="%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22canyon-search-262890%22%2C%0A%20%20%22private_key_id%22%3A%20%226e31f53055cd635ec73002115d56f73b45c62898%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQC%2B1UuKnZtEe7%2FL%5CnV3rH7z2wnxpC6lrlXbWto%2FQ8y3l5rtqO9IjbhmIooQHIyS6gQ0pISEgToKYI8WVq%5CnNXr1A2Anl5b6hyoYhzQh3%2FhypqNVbYKmm%2FJoMtBA6%2FJNi16CaHWm0uK8SiiUIWoZ%5Cns11QMgl1EERyOKbeR%2BQ1tEi4TFZMcdOPGoLG5W0oFP4%2BMUTw5w7iYixW%2FiOJq84C%5CnA7xP%2BL0obMrnRAY2NpRFr7Ry%2Blnat2YXuCBS%2BUfz8TO3xAj4xR2k7rpfctZYgRjK%5CnJ4FWMUhjjaLovNnBWtUXT4crgI9g0CkZOk3IoRMYq6OyfOHh48LtomYHmPuwpvMJ%5CnJ7w%2F4gKfAgMBAAECggEBAI1Te0Fp3S5Hk0%2BtNpHQ%2FNfLzHAYDT7mOoEg9eT8L7dN%5CnJjFOqfghupoqOx8O1wf7LY0ActiOVcgztg6FEs1XNaO8oSRia2uE3bfknaOTA01l%5Cn76chwNEoKJCb7HM%2FLrvXTqJAdYhKR2kEogXsjsOwes6GQJpymCnwBfM708shRZwQ%5CnOodrC5C6XAL9VbPH7Fh0MxB5UdyHx1HtyBBeFV2Uu8lq5mPmqPTgUCx3OFzSZQWc%5CnLkbMOWsCPgQRz8BZqwT9lFOJGdC3%2FSpt9nd7IK088TGA2yJ73brOcgE4uniug0IT%5Cnhc9sC6WpwE0PzYlqNO67qR0pLVMyILAhjoE98tpbGRkCgYEA%2BTFgXMI4eQ72NIm8%5CnfLkahMoajMhqi8HE%2BjZyQtoDa2kTw6nKwTGzVr45FXTFoAsmgz%2FmwQDloAgxxRGv%5CnpE9Y9lwDxk909WFElv10N%2FqWPk05uZsA3BzIgU3v6mnfkiNcyMFgsiNGpxAdUMyM%5Cn2fms3hefdAiP%2FH4Ot%2F1ogjyzxmMCgYEAxAvOH5A8M3GNK3%2FnEKKt8cB8%2FUVDJByV%5CnfRYPU5StPEd9nRCKI2p75ze520k81Wg96bCDvDWZ72Zds33CQua4VllXKKaPVIi6%5CnjE83PohUmyv4DpvUSMJl8WhWz4xNpX6xU5LjhhXJ35Fp%2B%2F0GkTLR2apaQe4TOY3H%5CnmRTemrg2uZUCgYB%2BdSo7qGxUMt2Kp%2BM5QA5PGOkETKiVJ844U%2B0EM%2FLMTVS0VLQJ%5Cn%2BpjSClKZqtqnb0EqFgGaLERbRA1Nvr3tmj7BNszLlIL8C1JtdU3HIqmgEDydDiYP%5CnjaPKyqxXv0avuLZbQpc5j2FJYood%2BM%2F5xhSN2FsY3UeEkMwTXsvsW7W3lQKBgQCj%5CntZP36ZNMBiuzwofq7V5B%2FdKiEN%2BjXTc8EFrWGdab%2BrsbmL8yGe7Dw1YxlzP0parl%5Cn5Z%2FsX%2Fpe3uWqSH8bLN2MReixqn0QQ2k8V74zOtckCRCI6nnYFHXapJ2xjWEdrPFZ%5Cnb9UNmE5OoniVk9KTF5QDpuzeF3f4XLvrynClVOVmDQKBgQCYoBEYRB6UtsjJqGHs%5CniTzqbwdmVnrBPIG9e6CIj2m%2FHDvVpOFwNzW1%2BxfODfav%2FiwrCjHwFHEiqPtQzl8V%5CnHGusCPUxGgG48zJsuKORpUudZrw%2B5y4MduSWydX5u1JDQm%2FR641Dh5%2BiRrtRtyqP%5CnsMU0xEjtRMU1xw3kziYPsSP0SA%3D%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22gke-workload-xknj%40canyon-search-262890.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22143434430456068799249%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fgke-workload-xknj%2540canyon-search-262890.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
ENV LOG_LEVEL=info
ENV WORKERS=4
USER 1000
# runtime defaults
# runtime defaults
WORKDIR /app
ENV TZ=UTC
# runtime defaults
USER 1000
ENV WORKERS=4
ENV LOG_LEVEL=info
COPY . /app
ENV TZ=UTC
ENV WORKERS=4
EXPOSE 8080
USER 1000
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
ENV LOG_LEVEL=info
# runtime defaults
ENV SAS_TOKEN="sv=2021-04-10&ss=b&srt=sco&sp=rw&se=2021-08-06T15:22:45Z&st=2021-08-06T07:22:33Z&spr=https&sig=MYnhgfTuCraytq3iYZOpPTfeOBQgg%2BVgEhdVQiUNwuc%3D"
ENV LOG_LEVEL=info
WORKDIR /app
ENV TZ=UTC
ENV WORKERS=4
ENV TZ=UTC
ENV LOG_LEVEL=info
ENV TZ=UTC
ENV CFG_A_B64="UGx1bWUyMDE4Lg=="
COPY . /app
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
# runtime defaults
USER 1000
# runtime defaults
WORKDIR /app
USER 1000
ENV LOG_LEVEL=info
USER 1000
COPY . /app
WORKDIR /app
ENV LOG_LEVEL=info
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
ENV WORKERS=4
ENV TZ=UTC
WORKDIR /app
ENV GOOGLE_API_KEY="AIza5yLCHjvq0bkETLWwbJrir3BudE6P3NQhdZO"
USER 1000
ENV WORKERS=4
USER 1000
COPY . /app
ENV TZ=UTC
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
WORKDIR /app
USER 1000
ENV TZ=UTC
ENV TZ=UTC
ENV AZURE_STORAGE_KEY="11WuApdSqT4Am3DhEzJsSqx7tBVeXfCnbdMZ9xIRlZJJ9mgqjH/lQTdXVrtmGTA1svFYDcMa+bzntpCeBirvYA=="
ENV LOG_LEVEL=info
# runtime defaults
EXPOSE 8080
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
ENV TZ=UTC
ENV WORKERS=4
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
COPY . /app
# runtime defaults
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
ENV INTEGRITY="sha512-qnAg6icNmmcw2aVBA50+/BaDxJv0CbLRH9kgev3YbWy6BtI6RpcPMBllpaCVTZc4yQvbiufJUcV26AjTlGgS+g=="
COPY . /app
ENV TZ=UTC
USER 1000
CMD ["/app/run.sh"]