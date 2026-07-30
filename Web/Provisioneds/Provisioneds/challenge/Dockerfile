FROM php:8.4-apache

RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        unzip \
        supervisor \
        mariadb-server \
        mariadb-client \
        gcc \
        libfreetype6-dev \
        libicu-dev \
        libjpeg62-turbo-dev \
        libpng-dev \
        libzip-dev && \
    rm -rf /var/lib/apt/lists/*

COPY readflag.c /tmp/readflag.c
COPY flag.txt /root/flag.txt
RUN gcc /tmp/readflag.c -o /readflag && \
    chown root:root /readflag && chmod 4755 /readflag && \
    chown root:root /root/flag.txt && chmod 600 /root/flag.txt && chmod 700 /root && \
    rm /tmp/readflag.c

RUN docker-php-ext-configure gd --with-freetype --with-jpeg && \
    docker-php-ext-install -j"$(nproc)" gd intl mysqli pdo_mysql zip opcache

WORKDIR /var/www/html

RUN curl -fsSL "https://downloads.joomla.org/cms/joomla6/6-1-2/Joomla_6-1-2-Stable-Full_Package.zip?format=zip" \
        -o /tmp/joomla.zip && \
    rm -rf /var/www/html/* && \
    unzip -q /tmp/joomla.zip -d /var/www/html && \
    rm /tmp/joomla.zip && \
    chown -R www-data:www-data /var/www/html

COPY plugin/ /opt/extensions/plg_system_gatehouse
COPY config/supervisord.conf /etc/supervisord.conf
COPY scripts/entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh && \
    mkdir -p /run/mysqld /var/lib/mysql && \
    chown -R mysql:mysql /run/mysqld /var/lib/mysql

EXPOSE 80

ENTRYPOINT ["/entrypoint.sh"]
