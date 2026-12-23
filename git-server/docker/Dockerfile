FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
      git nginx fcgiwrap spawn-fcgi \
    && rm -rf /var/lib/apt/lists/*

COPY nginx.conf /etc/nginx/nginx.conf
COPY entrypoint.sh /entrypoint.sh
COPY post-receive-create.sh /usr/local/share/git-hooks/post-receive
COPY git-http-backend-wrapper.sh /usr/local/bin/git-http-backend-wrapper.sh
RUN chmod 0755 /entrypoint.sh /usr/local/share/git-hooks/post-receive /usr/local/bin/git-http-backend-wrapper.sh

EXPOSE 8080
ENTRYPOINT ["/entrypoint.sh"]