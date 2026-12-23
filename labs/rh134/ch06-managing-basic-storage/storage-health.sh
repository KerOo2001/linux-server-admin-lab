#!/bin/bash

echo "=== Storage Health Check ==="

echo "=== Disk Usage ==="
df -hT -x iso9660 -x tmpfs -x devtmpfs

echo "=== Swap status ==="
swapon --show

echo "=== Fstab Verification ==="
findmnt --verify

echo "=== Disk Usage Alerts ==="

df --output=pcent,target -x iso9660 -x tmpfs -x devtmpfs | awk 'NR > 1 {
    gsub("%", "", $1)
    if ($1 >= 80) {
        print "Warning: " $2 " " $1 "%"
        warnings++
    }
}
END {
    if (warnings == 0)
        print "OK: All monitored filesystems are below 80%"
}'
