#!/bin/sh

. /lib.subr

set -e

if [ "$1" = "uptime-kuma" ]; then
    shift

    create_user

    chown -R noroot:noroot /var/db/uptime-kuma

    set -- su-exec noroot node server/server.js "$@"
fi

exec "$@"
