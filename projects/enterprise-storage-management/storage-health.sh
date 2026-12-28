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
