# Pinned by tag and multi-arch index digest; bump both to upgrade.
FROM docker.io/deluan/navidrome:0.65.0@sha256:9e53a54af883627d7c4ca54a7a11c804e4b89844544eb715656fa93badce0ce4

USER root

# Navidrome image is Alpine-based. The OpenHost auth-proxy sidecar uses
# only the Python stdlib.
RUN apk add --no-cache python3

COPY start.sh /app/start.sh
COPY auth_proxy.py /app/auth_proxy.py
COPY seed_admin.py /app/seed_admin.py
RUN chmod +x /app/start.sh

EXPOSE 3000

ENTRYPOINT []
CMD ["/app/start.sh"]
