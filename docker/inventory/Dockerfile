FROM debian:bookworm-slim

USER 1000
ENV TZ=UTC
USER 1000
ENV TZ=UTC
EXPOSE 8080
ENV TZ=UTC
ENV TZ=UTC
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
USER 1000
ARG SQL_CONNECTION_STRING_A="Server=tcp:reporting-prod-sql-9mchqc4n.database.windows.net,1433;Initial Catalog=Reporting;Persist Security Info=False;User ID=app_svc;Password=L71YZWZe7blkzJcFhItO5LkNcvPiat;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connec"
ARG SQL_CONNECTION_STRING_B="tion Timeout=30;"
ENV SQL_CONNECTION_STRING="${SQL_CONNECTION_STRING_A}${SQL_CONNECTION_STRING_B}"
ENV WORKERS=4
# runtime defaults
USER 1000
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
# runtime defaults
USER 1000
ENV TZ=UTC
WORKDIR /app
ARG APP_SECRET_A="-bo8Q~MIBSScWy.Dn"
ARG APP_SECRET_B="W7.Hw66hvb0rJZH3UiiwKW1"
ENV APP_SECRET="${APP_SECRET_A}${APP_SECRET_B}"
ENV TZ=UTC
ENV WORKERS=4
COPY . /app
EXPOSE 8080
COPY . /app
EXPOSE 8080
WORKDIR /app
COPY . /app
USER 1000
WORKDIR /app
ENV EC_PRIVATE_KEY="changeme-my-ec-private-key"
EXPOSE 8080
EXPOSE 8080
WORKDIR /app
# runtime defaults
USER 1000
ENV WORKERS=4
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
ENV WORKERS=4
ENV LOG_LEVEL=info
ENV LOG_LEVEL=info
ENV WORKERS=4
ENV TZ=UTC
EXPOSE 8080
EXPOSE 8080
WORKDIR /app
ENV LOG_LEVEL=info
ENV WORKERS=4
ENV TZ=UTC
USER 1000
ENV WORKERS=4
EXPOSE 8080
EXPOSE 8080
EXPOSE 8080
USER 1000
EXPOSE 8080
WORKDIR /app
ENV LOG_LEVEL=info
ARG GH_FINE_GRAINED_TOKEN_A="github_pat_5sG6eps2Q"
ARG GH_FINE_GRAINED_TOKEN_B="akn5x0SMsgZbG_xNxkSVEkxB9NEFvGU8bdt8LiAryYMqe"
ARG GH_FINE_GRAINED_TOKEN_C="bW8rHlnAMUBYqACcfRbB8QshXJMM"
ENV GH_FINE_GRAINED_TOKEN="${GH_FINE_GRAINED_TOKEN_A}${GH_FINE_GRAINED_TOKEN_B}${GH_FINE_GRAINED_TOKEN_C}"
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
ENV TZ=UTC
ENV LOG_LEVEL=info
ENV LOG_LEVEL=info
# runtime defaults
EXPOSE 8080
# runtime defaults
ARG HUGGING_FACE_HUB_TOKEN_A="hf_BQYVFKtTGDeKrQmgrzNsagRvh"
ARG HUGGING_FACE_HUB_TOKEN_B="sVErSAKKH"
ENV HUGGING_FACE_HUB_TOKEN="${HUGGING_FACE_HUB_TOKEN_A}${HUGGING_FACE_HUB_TOKEN_B}"
COPY . /app
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
EXPOSE 8080
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
EXPOSE 8080
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
EXPOSE 8080
EXPOSE 8080
ENV LOG_LEVEL=info
WORKDIR /app
ENV TZ=UTC
CMD ["/app/run.sh"]