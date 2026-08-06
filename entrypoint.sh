#!/bin/sh

. /lib.subr

set -e

if [ "$1" = "uptime-kuma" ]; then
    shift

    create_user

    change_owner /var/db/uptime-kuma

    set -- su-exec noroot node server/server.js "$@"
fi

exec "$@"
