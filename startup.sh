#!/bin/sh

WEB_ROOT=${WEB_ROOT:-'/var/www'}

## Create the web_root if it doesn't exist
[ -d "${WEB_ROOT}" ] || \
    mkdir -p "${WEB_ROOT}"

cp /var/www/* "${WEB_ROOT}"/
chown -R sqlpage:sqlpage "${WEB_ROOT}"

su -c sqlpage sqlpage
