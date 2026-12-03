FROM ghcr.io/appleboy/drone-lambda:1.3.9@sha256:ad8fe68db5b67a05f1c239d9e00978bc8c60df0b7af97b9d39171f7baab1a18b

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
