#!/bin/bash

set -euo pipefail
export LC_ALL=C

FS_THRESHOLD=80
VG_THRESHOLD=15

echo "=== Storage Health Report ==="
date
hostname

echo "=== Filesystem Usage ==="
df -hT -x iso9660 -x tmpfs -x devtmpfs

echo "=== Swap Status ==="
swapon --show

echo "=== Fstab Verification ==="
findmnt --verify

echo "=== LVM Inventory ==="
pvs
vgs
lvs

echo "=== Filesystem Alerts ==="
df --output=pcent,target -x iso9660 -x tmpfs -x devtmpfs |
awk -v limit="$FS_THRESHOLD" 'NR > 1 {
    gsub("%", "", $1)
    if ($1 >= limit)
        print "[WARNING]", $0 "%"
}'

echo "=== LVM Capacity Alerts ==="
vgs --noheadings --units m --nosuffix -o vg_name,vg_size,vg_free |
awk -v limit="$VG_THRESHOLD" '{
    free_pct = ($3 / $2) * 100
    status = (free_pct < limit) ? "WARNING" : "OK"
    printf "[%s] %s: %.2f%% free\n", status, $1, free_pct
}'

echo "=== Stratis Storage Health ==="
if command -v stratis >/dev/null 2>&1; then
    systemctl is-active stratisd || echo "[WARNING] Stratis service inactive"
    stratis pool list
    stratis filesystem list
    stratis blockdev list
else
    echo "[INFO] Stratis not installed"
fi

echo "=== VDO Storage Health ==="
if command -v vdostats >/dev/null 2>&1; then
    vdostats --human-readable

    echo "=== VDO Capacity Alerts ==="
    vdostats --human-readable |
    awk -v limit="$FS_THRESHOLD" 'NR > 1 && $5 ~ /%$/ {
        usage = $5
        gsub("%", "", usage)
        status = (usage >= limit) ? "WARNING" : "OK"
        printf "[%s] %s: %s%% physical usage\n", status, $1, usage
    }'

    echo "=== VDO Optimization Status ==="
    lvs --select 'segtype=vdo-pool' \
        -o lv_name,vdo_compression,vdo_deduplication
else
    echo "[INFO] VDO not installed"
fi

echo "=== Storage Mount Verification ==="
for path in /srv/stratis-data /srv/vdo-data; do
    if mountpoint -q "$path"; then
        echo "[OK] $path is mounted"
    else
        echo "[WARNING] $path is not mounted"
    fi
done

echo "=== End of Storage Health Report ==="
