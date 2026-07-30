#!/bin/sh

DB_NAME="joomla"
DB_USER="joomla"
DB_PASS="joomla"
DB_PREFIX="j61_"
ADMIN_USER="adminuser"
ADMIN_PASS="$(tr -dc 'A-Za-z0-9' < /dev/urandom | head -c 32)"
PLUGIN_SOURCE="/opt/extensions/plg_system_gatehouse"
PLUGIN_TARGET="/var/www/html/plugins/system/gatehouse"

mkdir -p /run/mysqld /var/www/html/tmp /var/www/html/logs
chown -R mysql:mysql /run/mysqld /var/lib/mysql
chown -R www-data:www-data /var/www/html

if [ ! -d /var/lib/mysql/mysql ]; then
    mariadb-install-db --user=mysql --datadir=/var/lib/mysql --skip-test-db >/dev/null
fi

mysqld_safe --datadir=/var/lib/mysql --bind-address=127.0.0.1 >/tmp/mysqld.log 2>&1 &

attempts=0
until mysqladmin ping --protocol=socket -uroot --silent; do
    attempts=$((attempts + 1))
    if [ "$attempts" -ge 60 ]; then
        echo "MariaDB did not become ready in time" >&2
        tail -n 80 /tmp/mysqld.log >&2 || true
        exit 1
    fi
    sleep 1
done

mysql --protocol=socket -uroot <<SQL
CREATE DATABASE IF NOT EXISTS ${DB_NAME} CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS '${DB_USER}'@'localhost' IDENTIFIED BY '${DB_PASS}';
CREATE USER IF NOT EXISTS '${DB_USER}'@'127.0.0.1' IDENTIFIED BY '${DB_PASS}';
GRANT ALL PRIVILEGES ON ${DB_NAME}.* TO '${DB_USER}'@'localhost';
GRANT ALL PRIVILEGES ON ${DB_NAME}.* TO '${DB_USER}'@'127.0.0.1';
FLUSH PRIVILEGES;
SQL

if [ ! -f /var/www/html/configuration.php ]; then
    php /var/www/html/installation/joomla.php install \
        --site-name="Eastreach Provision Office" \
        --admin-user="Provision Office Administrator" \
        --admin-username="${ADMIN_USER}" \
        --admin-password="${ADMIN_PASS}" \
        --admin-email="admin@example.test" \
        --db-type=mysqli \
        --db-host=127.0.0.1 \
        --db-user="${DB_USER}" \
        --db-pass="${DB_PASS}" \
        --db-name="${DB_NAME}" \
        --db-prefix="${DB_PREFIX}" \
        --db-encryption=0 \
        --public-folder="" \
        --no-interaction
fi

php /var/www/html/cli/joomla.php user:reset-password \
    --username="${ADMIN_USER}" \
    --password="${ADMIN_PASS}" \
    --no-interaction

printf '%s\n' "${ADMIN_PASS}" > /tmp/joomla-admin-password
chmod 600 /tmp/joomla-admin-password
echo "Joomla admin username: ${ADMIN_USER}"
echo "Joomla admin password for this startup: ${ADMIN_PASS}"

mkdir -p /var/www/html/plugins/system
rm -rf "${PLUGIN_TARGET}"
cp -R "${PLUGIN_SOURCE}" "${PLUGIN_TARGET}"
chown -R www-data:www-data "${PLUGIN_TARGET}"

plugin_count="$(mysql --protocol=socket -uroot -Nse "SELECT COUNT(*) FROM ${DB_NAME}.${DB_PREFIX}extensions WHERE type='plugin' AND folder='system' AND element='gatehouse';")"

if [ "${plugin_count:-0}" = "0" ]; then
    php /var/www/html/cli/joomla.php extension:discover --no-interaction
    php /var/www/html/cli/joomla.php extension:discover:install --no-interaction
fi

mysql --protocol=socket -uroot <<SQL
UPDATE ${DB_NAME}.${DB_PREFIX}extensions
SET enabled = 1
WHERE type = 'plugin' AND folder = 'system' AND element = 'gatehouse';
SQL

chown -R www-data:www-data /var/www/html

mysqladmin --protocol=socket -uroot shutdown || true

attempts=0
while mysqladmin ping --protocol=socket -uroot --silent 2>/dev/null; do
    attempts=$((attempts + 1))
    if [ "$attempts" -ge 30 ]; then
        echo "MariaDB did not stop cleanly" >&2
        exit 1
    fi
    sleep 1
done

exec supervisord -c /etc/supervisord.conf
