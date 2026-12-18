#!/bin/sh
set -e
unbound-anchor -a /var/lib/unbound/root.key || true
chown unbound:unbound /var/lib/unbound/root.key
exec unbound -d -c /etc/unbound/unbound.conf
