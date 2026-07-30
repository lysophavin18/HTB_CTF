FROM debian:bookworm-slim AS oatpp_builder
RUN apt-get update && apt-get install -y --no-install-recommends \
      build-essential cmake git ca-certificates && rm -rf /var/lib/apt/lists/*
WORKDIR /build
RUN git clone https://github.com/oatpp/oatpp.git \
 && cd oatpp && git checkout f83d648fd82dc222ef88aabbafb68efbd7d7bf50 \
 && mkdir build && cd build \
 && cmake .. -DCMAKE_BUILD_TYPE=Release -DOATPP_BUILD_TESTS=OFF \
 && make -j"$(nproc)" && make install
COPY src/internal /build/inner-ward
RUN cd /build/inner-ward && mkdir build && cd build \
 && cmake .. -DCMAKE_PREFIX_PATH=/usr/local -DCMAKE_BUILD_TYPE=Release \
 && make -j"$(nproc)"

FROM postgres:17.7-bookworm
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
      curl ca-certificates gnupg wget supervisor python3 python3-pip gcc make g++ \
      lsb-release apt-transport-https unzip git nginx openssl \
 && curl -fsSL https://deb.nodesource.com/setup_24.x -o /tmp/ns.sh && bash /tmp/ns.sh \
 && apt-get install -y --no-install-recommends nodejs \
 && rm -rf /var/lib/apt/lists/* /tmp/ns.sh

RUN curl -fsSL https://packages.sury.org/php/apt.gpg -o /etc/apt/trusted.gpg.d/sury-php.gpg \
 && echo "deb https://packages.sury.org/php/ bookworm main" > /etc/apt/sources.list.d/sury-php.list \
 && apt-get update \
 && apt-get install -y --no-install-recommends \
      php8.3-fpm php8.3-cli php8.3-xml php8.3-mbstring php8.3-curl \
      php8.3-sqlite3 php8.3-intl php8.3-zip php8.3-opcache php8.3-gmp php8.3-bcmath \
 && rm -rf /var/lib/apt/lists/*

ENV COMPOSER_ALLOW_SUPERUSER=1 \
    COMPOSER_NO_INTERACTION=1 \
    COMPOSER_MEMORY_LIMIT=-1
RUN curl -fsSL https://getcomposer.org/installer | php8.3 -- \
      --install-dir=/usr/local/bin --filename=composer --quiet
RUN composer create-project simplesamlphp/simplesamlphp:2.5.0 /opt/simplesamlphp \
      --no-dev --prefer-dist --no-progress \
 && cd /opt/simplesamlphp \
 && composer require simplesamlphp/simplesamlphp-module-sqlauth:^1.4 \
      --no-progress --update-no-dev

RUN PGVER="$(dpkg-query -W -f='${Version}' postgresql-17)" \
 && wget -q "https://apt-archive.postgresql.org/pub/repos/apt/pool/main/p/postgresql-17/postgresql-17-dbgsym_${PGVER}_amd64.deb" -O /tmp/dbg.deb \
 && dpkg -i /tmp/dbg.deb && rm /tmp/dbg.deb \
 || echo "WARN: 17.7 dbgsym fetch failed — confirm the archive URL/version, or ship a from-source --enable-debug build"

RUN wget -q https://github.com/traefik/traefik/releases/download/v3.7.1/traefik_v3.7.1_linux_amd64.tar.gz -O /tmp/t.tgz \
 && tar -xzf /tmp/t.tgz -C /usr/local/bin traefik && rm /tmp/t.tgz && chmod +x /usr/local/bin/traefik

RUN install -d /etc/apt/keyrings \
 && curl -fsSL https://packagecloud.io/varnishcache/varnish60lts/gpgkey -o /etc/apt/keyrings/varnish60.asc \
 && echo "deb [signed-by=/etc/apt/keyrings/varnish60.asc] https://packagecloud.io/varnishcache/varnish60lts/debian/ bookworm main" > /etc/apt/sources.list.d/varnish60.list \
 && apt-get update \
 && apt-get install -y --no-install-recommends varnish=6.0.18-1~bookworm \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY src/package.json ./
RUN npm install --omit=dev
COPY config/requirements.txt ./
RUN pip3 install --break-system-packages --no-cache-dir -r requirements.txt

COPY --from=oatpp_builder /build/inner-ward/build/inner-ward /app/bin/inner-ward
COPY --from=oatpp_builder /usr/local/lib /usr/local/lib
RUN ldconfig

RUN wget -q https://github.com/RonenNess/RPGUI/archive/048859e6e1a73bd8f5615555609db098beba4e9c.tar.gz -O /tmp/rpgui.tgz \
 && tar -xzf /tmp/rpgui.tgz -C /tmp \
 && mkdir -p /app/assets/rpgui && cp -r /tmp/RPGUI-*/dist/. /app/assets/rpgui/ \
 && wget -q "https://github.com/google/fonts/raw/main/ofl/ebgaramond/EBGaramond%5Bwght%5D.ttf" -O /app/assets/rpgui/EBGaramond.ttf \
 && wget -q "https://github.com/google/fonts/raw/main/ofl/cinzel/Cinzel%5Bwght%5D.ttf" -O /app/assets/rpgui/Cinzel.ttf \
 && sed -i '/googleapis/d' /app/assets/rpgui/rpgui.css \
 && rm -rf /tmp/rpgui.tgz /tmp/RPGUI-*

COPY src ./src
COPY config/db ./db
COPY config/traefik/traefik.yml /etc/traefik/traefik.yml
COPY config/traefik/dynamic.yml /etc/traefik/dynamic.yml
COPY config/supervisord.conf /etc/supervisor/conf.d/supervisord.conf
COPY config/entrypoint.sh /entrypoint.sh

COPY config/ssp/config.php            /opt/simplesamlphp/config/config.php
COPY config/ssp/authsources.php       /opt/simplesamlphp/config/authsources.php
COPY config/ssp/saml20-idp-hosted.php /opt/simplesamlphp/metadata/saml20-idp-hosted.php
COPY config/ssp/saml20-sp-remote.php  /opt/simplesamlphp/metadata/saml20-sp-remote.php
COPY config/ssp/themes                /opt/simplesamlphp/modules/vaultrune/themes
COPY config/nginx/nginx.conf          /etc/nginx/nginx.conf
COPY config/varnish/default.vcl       /etc/varnish/default.vcl
COPY config/static                    /app/static
COPY config/web                       /app/web
COPY config/php/fpm.conf              /etc/php/signet-fpm.conf

RUN useradd --create-home --home-dir /home/app --shell /usr/sbin/nologin app \
 && useradd --create-home --home-dir /home/signet --shell /usr/sbin/nologin signet \
 && (getent passwd varnish >/dev/null 2>&1 || useradd --system --no-create-home --home-dir /nonexistent --shell /usr/sbin/nologin varnish) \
 && chmod +x /entrypoint.sh \
 && chown -R root:root /usr/local/bin/traefik /app/bin \
 && chown app:app /etc/traefik/dynamic.yml && chmod 644 /etc/traefik/dynamic.yml \
 && mkdir -p /var/lib/signet && chown signet:signet /var/lib/signet

ENV NODE_ENV=production \
    PORT=8080 \
    REGISTRY_PORT=7000 \
    COURIER_PORT=7002 \
    INNER_WARD_PORT=7200 \
    SIGNET_DB_PATH=/var/lib/signet/users.sqlite \
    IDP_ENTITY_ID=urn:vaultrune:signet-idp \
    REGISTRY_DB_PATH=/app/data/registry.db
RUN mkdir -p /app/data && chown signet:signet /app/data

COPY readflag.c /tmp/readflag.c
COPY flag.txt /root/flag.txt
RUN gcc /tmp/readflag.c -o /readflag \
 && chown root:root /readflag && chmod 4755 /readflag \
 && chown root:root /root/flag.txt && chmod 600 /root/flag.txt && chmod 700 /root \
 && rm /tmp/readflag.c

EXPOSE 8080
CMD ["/entrypoint.sh"]
