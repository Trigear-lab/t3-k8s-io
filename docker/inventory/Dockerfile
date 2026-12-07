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
ENV JWT_TOKEN="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmlkZW50aXR5LmludGVybmFsL29hdXRoMiIsInN1YiI6IjQ4NDQzNjE5IiwiYXVkIjoiYXBpIiwiaWF0IjoxNzg0NTI0MzExLCJleHAiOjE3ODUxMjkxMTEsImp0aSI6IjIxMzU5NDYzLTc4MDYtNGU3Mi04NDRlLTkxMWI2OTk4YTE3ZSJ9.ezNC__Tz-hupEOEiP6cvZHD4nPnYzDTCODczGv-yOTI"
ENV JWT_SIGNING_SECRET="WPP_w8KGQO3L0sEivIyj7Ey0xXx%26JCl83FE%23%3Dy5y%5EWWo%40l%5EQ0F%2BUq%3D%5E~Oaz.Y"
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
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates
ENV TZ=UTC
ENV LOG_LEVEL=info
ENV LOG_LEVEL=info
# runtime defaults
EXPOSE 8080
# runtime defaults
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