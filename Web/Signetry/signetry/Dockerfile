FROM node:22-alpine AS frontend
WORKDIR /fe
COPY crownspire/frontend/package.json crownspire/frontend/package-lock.json ./
RUN npm ci --no-audit --no-fund
COPY crownspire/frontend/ ./
RUN npm run build

FROM golang:1.26-bookworm AS gateway
WORKDIR /src
COPY crownspire/go.mod crownspire/go.sum ./
RUN go mod download
COPY crownspire/main.go ./
COPY crownspire/internal ./internal
COPY crownspire/cmd ./cmd
RUN CGO_ENABLED=1 go build -ldflags="-s -w" -o /crownspire . \
 && CGO_ENABLED=0 go build -ldflags="-s -w" -o /wardenbot ./cmd/wardenbot

FROM maven:3.9-eclipse-temurin-11 AS registry
WORKDIR /src
COPY signetry/pom.xml .
COPY signetry/src ./src
RUN --mount=type=cache,target=/root/.m2 mvn -q -B -DskipTests package

FROM eclipse-temurin:11-jre
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      redis-server apache2 wget gnupg ca-certificates fonts-liberation \
 && wget -q -O /tmp/chrome.deb https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb \
 && apt-get install -y --no-install-recommends /tmp/chrome.deb \
 && rm -f /tmp/chrome.deb \
 && rm -rf /var/lib/apt/lists/*

COPY --from=gateway /crownspire /usr/local/bin/crownspire
COPY --from=gateway /wardenbot /usr/local/bin/wardenbot
COPY --from=frontend /fe/dist /app/web
COPY --from=registry /src/target/signetry.jar /app/signetry.jar
COPY --from=registry /src/target/libs /app/libs
COPY apache/signetry.conf /etc/apache2/signetry.conf

COPY signetry/flag.txt /flag.txt
COPY entrypoint.sh /usr/local/bin/entrypoint.sh

RUN useradd -r -s /usr/sbin/nologin registry \
 && chmod 0444 /flag.txt \
 && chmod 0755 /usr/local/bin/entrypoint.sh \
 && mkdir -p /app/pending /app/web/assets /var/www/uploads /var/www/html \
 && chown registry:registry /app/pending \
 && printf 'Conclave attachment store\n' > /var/www/html/index.html \
 && chmod 0755 /var/www/uploads

WORKDIR /app
EXPOSE 1337
ENV PORT=1337 \
    GATEWAY_LISTEN=127.0.0.1:8090 \
    GATEWAY_INTERNAL=http://127.0.0.1:8090 \
    STATIC_DIR=/app/web \
    REGISTRY_URL=http://127.0.0.1:1338 \
    REDIS_SHARDS=shard0=127.0.0.1:6379,shard1=127.0.0.1:6380 \
    UPLOAD_DIR=/var/www/uploads \
    BROWSER_BIN=/usr/bin/google-chrome
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
