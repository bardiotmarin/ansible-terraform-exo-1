#!/bin/bash
set -e

# Start MariaDB (mysqld_safe is the standard way in Docker without systemd)
# We run it in background
/usr/bin/mysqld_safe --datadir='/var/lib/mysql' > /dev/null 2>&1 &

# Wait a bit for DB to start
sleep 5


# Start Apache in foreground
source /etc/apache2/envvars
exec /usr/sbin/apache2 -D FOREGROUND
