# Chapter 06 - Storage Management Command Reference

## 1. Storage Inspection

| Command | Purpose |
|---|---|
| `lsblk` | List block devices and partitions |
| `lsblk -f` | Display filesystem types, UUIDs and mount points |
| `blkid` | Display block device identifiers |
| `df -hT` | Display filesystem usage and types |
| `free -h` | Display RAM and swap usage |
| `wipefs /dev/sda` | Inspect existing disk signatures |

## 2. Partition Management

```bash
parted /dev/sda print
parted /dev/sda unit MiB print free
fdisk -l
```

Partition creation syntax:

```bash
parted DEVICE mkpart NAME FS-TYPE START END
```

Partition size calculation:

```text
End = Start + Size
```

## 3. Filesystem Creation

```bash
mkfs.xfs /dev/sda1
mkfs.ext4 /dev/sda2
mkfs.vfat /dev/sda3
```

Warning: Formatting a partition can destroy existing data.

## 4. Mount Management

```bash
mkdir -p /srv/app-data
mount /dev/sda1 /srv/app-data
umount /srv/app-data
findmnt --mountpoint /srv/app-data
```

## 5. Persistent Mounting

Configuration file:

```text
/etc/fstab
```

Field structure:

```text
DEVICE MOUNTPOINT FSTYPE OPTIONS DUMP PASS
```

Verification commands:

```bash
findmnt --fstab
findmnt --verify
sudo systemctl daemon-reload
mount /srv/app-data
```

## 6. Swap Management

```bash
mkswap /dev/sda5
swapon /dev/sda5
swapoff /dev/sda5
swapon -p 10 /dev/sda5
swapon --show
swapon -a
```

Higher numerical swap priorities are preferred.

## 7. Swap File Creation

```bash
dd if=/dev/zero of=/swapfile bs=1M count=512
chmod 600 /swapfile
mkswap /swapfile
swapon /swapfile
```

Persistent configuration:

```text
/swapfile none swap defaults 0 0
```

## 8. Troubleshooting

```bash
lsblk -f
findmnt --mountpoint /srv/logs
findmnt --fstab --mountpoint /srv/logs
journalctl -u srv-logs.mount --no-pager
```

## 9. Storage Monitoring

```bash
df -hT -x iso9660 -x tmpfs -x devtmpfs
df --output=pcent,target
swapon --show
findmnt --verify
```

## 10. AWK Fundamentals

| Expression | Purpose |
|---|---|
| `$0` | Entire input line |
| `$1` | First field |
| `$2` | Second field |
| `NR` | Current record number |
| `NR > 1` | Skip the first line |
| `gsub()` | Replace matching text |
| `if` | Conditional execution |
| `warnings++` | Increment a counter |
| `END` | Execute after processing all input |

## 11. Documentation

```bash
man lsblk
man parted
man df
man findmnt
man fstab
man swapon
man awk
```

Manual navigation:

- `/keyword`: Search
- `n`: Next match
- `N`: Previous match
- `q`: Quit
