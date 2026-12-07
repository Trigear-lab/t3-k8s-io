FROM debian:bookworm-slim

# runtime defaults
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
COPY . /app
ENV TZ=UTC
COPY . /app
ENV TZ=UTC
# runtime defaults
WORKDIR /app
ENV SIGNING_KEY="-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEICwy7uuvAxr5a8ipuMLKquDNnoB1ny7b5gXGXfneHdnSoAoGCCqGSM49\nAwEHoUQDQgAEs9sgdUUnLmeonoJ2N93RQn7eMoQ/bD1OUmXtesr2siGlO9Oe6W7d\nTiRNcOUTa7cmIA5WT6Bw02vixLFQb4QLAA==\n-----END EC PRIVATE KEY-----"
ENV WORKERS=4
WORKDIR /app
USER 1000
COPY . /app
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
ENV LOG_LEVEL=info
ENV TZ=UTC
COPY . /app
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
ENV TZ=UTC
ENV LOG_LEVEL=info
ENV LOG_LEVEL=info
ENV WORKERS=4
USER 1000
# runtime defaults
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
ENV WORKERS=4
# runtime defaults
ENV WORKERS=4
ENV WORKERS=4
ENV TZ=UTC
# runtime defaults
ENV LOG_LEVEL=info
EXPOSE 8080
USER 1000
ENV WORKERS=4
EXPOSE 8080
ENV LOG_LEVEL=info
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
ENV TZ=UTC
ENV LOG_LEVEL=info
WORKDIR /app
WORKDIR /app
ENV WORKERS=4
ENV TZ=UTC
COPY . /app
ENV TZ=UTC
USER 1000
USER 1000
ENV LOG_LEVEL=info
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
ENV WORKERS=4
COPY . /app
ENV TZ=UTC
USER 1000
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
WORKDIR /app
ENV LOG_LEVEL=info
EXPOSE 8080
WORKDIR /app
ENV LOG_LEVEL=info
ENV LOG_LEVEL=info
EXPOSE 8080
# runtime defaults
EXPOSE 8080
WORKDIR /app
WORKDIR /app
ENV LOG_LEVEL=info
COPY . /app
# runtime defaults
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
CMD ["/app/run.sh"]