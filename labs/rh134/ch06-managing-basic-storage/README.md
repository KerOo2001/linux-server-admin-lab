# RH134 - Chapter 06: Managing Basic Storage

## Overview

This hands-on lab focuses on Linux storage administration, persistent filesystem mounting, swap management, and automated storage monitoring.

## Lab Environment

- Operating System: Red Hat Enterprise Linux 9.8
- Hypervisor: VMware Workstation
- Hostname: Server.kero
- Dedicated Lab Disk: /dev/sda (10 GiB)
- Partition Table: GPT

## Storage Configuration

| Device | Filesystem | Size | Mount Point |
|---|---|---|---|
| /dev/sda1 | XFS | 2 GiB | /srv/app-data |
| /dev/sda2 | EXT4 | 2 GiB | /srv/backups |
| /dev/sda3 | VFAT | 2 GiB | /mnt/shared |
| /dev/sda4 | Unused | 2 GiB | N/A |
| /dev/sda5 | Swap | 500 MiB | Swap |
| /dev/sda6 | XFS | 1 GiB | /srv/logs |
| /swapfile | Swap | 512 MiB | Swap |

## Skills Practiced

- Managing GPT and MBR partition tables.
- Creating and inspecting disk partitions.
- Creating XFS, EXT4, and VFAT filesystems.
- Configuring persistent mounts using UUIDs in /etc/fstab.
- Creating swap partitions and swap files.
- Configuring swap priorities.
- Troubleshooting filesystem mounting issues.
- Verifying persistent storage configuration after reboot.
- Using Linux manual pages to discover command options.

## Storage Health Check Script

The storage-health.sh script provides:

- Filesystem usage reports.
- Active swap information and priorities.
- Fstab configuration verification.
- Disk usage alerts at or above 80%.
- Bash and AWK-based output processing.

## Usage

```bash
sudo bash storage-health.sh
```

## Validation Results

- Persistent filesystem mounts verified after reboot.
- Swap configuration successfully restored after reboot.
- Swap partition priority configured to 10.
- Fstab verification completed with zero errors and four swap-related warnings.
- Disk usage alerts tested using simulated data.

## Current Limitations

- The alert threshold is fixed at 80%.
- Command failures are not explicitly handled.
- Mount paths containing spaces are not fully supported.
- Monitoring is executed manually rather than automatically.

## Status

Practical lab completed successfully.
