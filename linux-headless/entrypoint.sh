#!/bin/sh
set -eu
mkdir -p /data/media /data/config /run/psclips
if [ "$(id -u)" = "0" ]; then
    chown -R psclips:psclips /data /run/psclips 2>/dev/null || true
    if command -v setpriv >/dev/null 2>&1; then
        exec setpriv --reuid=psclips --regid=psclips --clear-groups \
            python3 /app/psclips-admin.py
    fi
fi
exec python3 /app/psclips-admin.py
