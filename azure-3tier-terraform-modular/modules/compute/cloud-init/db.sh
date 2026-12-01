#!/bin/bash
set -euxo pipefail
export DEBIAN_FRONTEND=noninteractive
apt-get update -y
apt-get install -y mysql-server

MYSQL_CONFIG="/etc/mysql/mysql.conf.d/mysqld.cnf"
sed -i -E 's/^[[:space:]#]*bind-address[[:space:]]*=.*/bind-address = 0.0.0.0/' "$MYSQL_CONFIG"
systemctl enable --now mysql
systemctl restart mysql
