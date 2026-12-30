FROM --platform=linux/amd64 docker.io/vaultwarden/web-vault@sha256:a13b0237bd87c1bc141f4e6e13d9edd9cd228dc055fb3ffc6fd2bfaad15ebbd7 AS vault
FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl libpq5 libssl3 libsqlite3-0 libmariadb3 tzdata && rm -rf /var/lib/apt/lists/*
COPY --chmod=0755 vaultwarden /usr/local/bin/vaultwarden
COPY --from=vault /web-vault /web-vault
COPY LICENSE.txt /usr/local/share/doc/vaultwarden/LICENSE.txt
ENV DATA_FOLDER=/data WEB_VAULT_FOLDER=/web-vault ROCKET_ADDRESS=0.0.0.0 ROCKET_PORT=8000
EXPOSE 8000
ENTRYPOINT ["/usr/local/bin/vaultwarden"]
