#!/bin/bash
# Linux Infrastructure Automation - Health Logger

DB_USER="linux_admin"
DB_PASS="SecurePass123"
DB_NAME="company_db"

# Gather core system details
KERNEL=$(uname -r)
DISK=$(df / | grep / | awk '{ print $5 }' | sed 's/%//g')

# Insert data directly into the local MariaDB database
mariadb -u"$DB_USER" -p"$DB_PASS" "$DB_NAME" -e "INSERT INTO system_metrics (kernel_version, disk_usage_percent) VALUES ('$KERNEL', $DISK);"

echo "[$(date)] Performance metrics successfully stored in MariaDB."
