#!/bin/sh
set -eu

ROOT=/etc/hydro

if [ -f "/root/.hydro/config.json" ]; then
    rm -f "/root/.hydro/config.json"
fi

if [ ! -f "/root/.hydro/addon.json" ]; then
    rm -f "/root/.hydro/addon.json"
fi

cp "$ROOT/config.json" "/root/.hydro/config.json"
cp "$ROOT/addon.json" "/root/.hydro/addon.json"

for script in /root/script.d/*.sh; do
    [ -f "$script" ] || continue

    lock="${script%.sh}.lock"
    [ ! -f "$lock" ] || continue

    printf 'Running init script: %s\n' "${script##*/}"
    sh -eu "$script"
    : > "$lock"
done

exec hydrooj --host 0.0.0.0 "$@"