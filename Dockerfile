FROM alpine:latest
RUN apk add --no-cache curl unzip ca-certificates \
    && curl -sL -o /tmp/core.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip \
    && unzip -oq /tmp/core.zip xray -d /usr/local/bin/ \
    && mv /usr/local/bin/xray /usr/local/bin/server \
    && chmod +x /usr/local/bin/server \
    && rm -rf /tmp/core.zip
COPY app.json /etc/app.json
EXPOSE 8080
CMD ["/usr/local/bin/server", "run", "-c", "/etc/app.json"]
