#!/bin/sh
set -eu

mkdir -p /run/fcgiwrap
chown www-data:www-data /run/fcgiwrap

spawn-fcgi \
  -s /run/fcgiwrap/fcgiwrap.sock \
  -M 0660 \
  -u www-data -g www-data \
  -U www-data -G www-data \
  -F 1 \
  -- /usr/sbin/fcgiwrap

exec nginx -g 'daemon off;'
