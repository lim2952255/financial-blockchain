#!/bin/sh
set -eu
for service in bank broker krx ksd kftc bok; do
  mysql -u root -p"$MYSQL_ROOT_PASSWORD" <<SQL
CREATE DATABASE IF NOT EXISTS ${service}_db;
CREATE USER IF NOT EXISTS '$DB_USERNAME'@'%' IDENTIFIED BY '$DB_PASSWORD';
GRANT ALL PRIVILEGES ON ${service}_db.* TO '$DB_USERNAME'@'%';
SQL
done
