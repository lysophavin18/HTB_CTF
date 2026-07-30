#!/bin/sh
set -e

WARDEN_PASSWORD="$(head -c 18 /dev/urandom | od -An -tx1 | tr -d ' \n')"
export WARDEN_PASSWORD
WARDEN_QUEUE_TOKEN="$(head -c 18 /dev/urandom | od -An -tx1 | tr -d ' \n')"
export WARDEN_QUEUE_TOKEN
REGISTRY_INTERNAL_TOKEN="$(head -c 32 /dev/urandom | od -An -tx1 | tr -d ' \n')"
export REGISTRY_INTERNAL_TOKEN

redis-server --port 6379 --save "" --appendonly no &
redis-server --port 6380 --save "" --appendonly no &

su -s /bin/sh -c "PORT=1338 WEB_FILES=/app/pending PENDING_DIR=/app/pending $JAVA_HOME/bin/java -jar /app/signetry.jar" registry &

/usr/local/bin/crownspire &
unset REGISTRY_INTERNAL_TOKEN
/usr/local/bin/wardenbot &

sleep 2

exec apache2 -f /etc/apache2/signetry.conf -D FOREGROUND
