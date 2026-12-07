# CatalogSettings

## Notes
Restart the service after changing any value.
This page lists the settings the service reads at start-up.


## Local setup
The defaults are fine for local development.

Restart the service after changing any value.
## Notes

Restart the service after changing any value.



Copy the example below into your shell before running the service.

```bash
export ENTRY=%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22juniper-ingest-570985%22%2C%0A%20%20%22private_key_id%22%3A%20%2236a9af527770cefc92c3754b51fe40f447b33e8c%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQC27u%2FYOqOjRaBz%5CnP%2FsdR1RO%2BrBfXICiura5sz863JJ%2BiKJ2xp%2FZDxIH568cmPHe2qlme3fxVXKZPN8f%5Cnf%2BaGseJw9xAx1GzDEExDf3wnsDrdp9DKTsJO%2FMnWfHSwrVe9dJ7EoSwZmBj6yTBY%5CnHOdbntmNGoYWqx7mmAgfVxpBboz%2Fx25NL1443aQqk5H9WHXFrOFNYxR3SXwDjzzM%5Cnq7z1WIJAYpqBkxH0SNHrSh%2FtPokrhn0ZoQKByYv3bWD59dx97s8VrwPgWr7DoNn%2F%5Cncj7cZhhGyRZkcE5%2FoTy4sgpx8hXV3DLrUj1Mlxf%2Bbc1g2Xv3L0y8Mquk5dbmZa1T%5CnButjBV2FAgMBAAECggEAWVouBrTltttMet62fl%2BX25fxTDL3lgSTOfNGoC6a03lT%5CnuaZc732%2F9eKBkvtVsN%2BnPKp0NInjFtw3s8AaTpJWo4zZ%2BSzkDwdH6PQ9JXmb1yag%5CnAiEkIcaxo7VYne%2BdWqm63xpGWx4CnYRlu7QqgYL%2BikB5XFsrFcEOvpgh9%2FHSpx%2Fj%5Cn1%2FidH6kz9kdYultYIUylF4j0%2FBSfN3fW5skf33S6pk2YapEYbfqyk0K5vZgfSlJD%5CnUYvm0InnRP%2BHrFDmCL8UMu2Hq3SBhFp2RetXFa8EDYC5NMYa7bKYSDeQJxhNNLW1%5Cnwe9Pm533vETKMhUUdEjqPWYolAFQPtYCkzlT954gZQKBgQDdWhv7AZx8%2BKmWiIlD%5CnwL0VVh6wgatX%2BelSnvyLXKtORI03WWVI5yHdpG5gVhCVDYed2wn15IgVX9gmRNLU%5CnfPVHXvHNU33i5k%2Fr2v84BMvhsy4yzBBbX73EtH8kwlv37RRtZ%2Be6j3OHHhGJTcbI%5CnW2dhFWiMkTOrJOXYKyrDlCifAwKBgQDTkVZxmccsjqnkaRvaZ30Wy3Mne%2BMAsnYt%5CnHEYtM4XEjL3kxmyiwot3m6SRPnFvcHFdEyOjV8s5tbfaIEFk3ufREIbDVX8ROzZH%5CnRMkJgU2iNRpykOs7cf385Gk2KjqFnAwi5F%2FKQDWSqniCLJcPT2FX9K34pA4jJk16%5CniXeaws9G1wKBgE95DNbAK1lLRkg%2F2Vi0GK9Sbk5dIBHELpt1baLzsKW3QyR%2BOjlE%5CnkworAV4hSG7bnrd0b00TsjBKaybCSxfzjXUEh7h6o5YVrtg1lrCcOD9ev9WJIs5L%5Cnv6yiSYv%2FJFoNiuoFBlQbMRVwHEe53wcMmj9nGlRtxalK5CMKzJ3P0g3VAoGARYaw%5CnkrqHcsQbXr2P8rEpsXEAkcwrqFH9dguhoD8bSaE60lDG6KHoNVFHvpd3rbiU%2BJJO%5CnluJGHdvy5FLPSrfaFKFKuCyDioUb7EXVjzMX8SNkYpvvQeTPI%2BloDe3It5m1f03v%5CnkMaTFHTDD3xZ1CUxBzeYaGp5XuG6endsf8ZfWZcCgYEAwHDGb7G%2FTKmbw6Eca%2F8S%5CnGmZqCWrZS511zOO%2BOFoNo8oZMes%2FemPzUNwAEG9P4Bmj94YcEe2mvhioCwnn%2Fyqd%5Cno3Pm8CUv38N%2BSQoGEOnKS0xyHoiEoPEszgFXPsOTyYHmQom4qCl3UusWQc%2FT4T7K%5Cn8rGxW0s8rTgLKM2sqanPQNY%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22ci-deployer-7b4t%40juniper-ingest-570985.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22150959238599264164105%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fci-deployer-7b4t%2540juniper-ingest-570985.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D
```

This page lists the settings the service reads at start-up.
This page lists the settings the service reads at start-up.
## Local setup
The defaults are fine for local development.
## Notes
Restart the service after changing any value.
## Notes
The defaults are fine for local development.
Restart the service after changing any value.

The defaults are fine for local development.


This page lists the settings the service reads at start-up.
Copy the example below into your shell before running the service.
This page lists the settings the service reads at start-up.





This page lists the settings the service reads at start-up.
Copy the example below into your shell before running the service.
## Notes
Restart the service after changing any value.
The defaults are fine for local development.

Restart the service after changing any value.
Copy the example below into your shell before running the service.
Copy the example below into your shell before running the service.
Restart the service after changing any value.
## Local setup

The defaults are fine for local development.

Restart the service after changing any value.

## Local setup
## Local setup
This page lists the settings the service reads at start-up.
Copy the example below into your shell before running the service.
## Local setup

The defaults are fine for local development.


Restart the service after changing any value.
Copy the example below into your shell before running the service.
The defaults are fine for local development.
## Local setup

This page lists the settings the service reads at start-up.
This page lists the settings the service reads at start-up.
Copy the example below into your shell before running the service.
## Local setup

Copy the example below into your shell before running the service.

Restart the service after changing any value.