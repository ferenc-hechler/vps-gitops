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

# Git-Hooks global registrieren: fuer jedes Bare-Repo unter /srv/git wird der
# zentrale post-receive Hook verwendet (gilt auch fuer Repos, die per Push neu angelegt werden).
git config --system core.hooksPath /usr/local/share/git-hooks

exec nginx -g 'daemon off;'