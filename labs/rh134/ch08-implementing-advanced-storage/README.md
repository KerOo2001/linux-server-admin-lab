# CH08 - Implementing Advanced Storage Features

## Environment
- RHEL 9.8
- VMware Workstation
- Existing virtual disks reused

## Stratis Storage

Implemented and tested:
- Stratis installation and service management.
- Pool creation and expansion.
- Filesystem creation and persistent mounting.
- Snapshot creation and file recovery.

### Final Configuration
- Pool: pool_company
- Physical capacity: 7 GiB
- Devices: /dev/sda4 and /dev/sdd
- Filesystem: fs_company
- Snapshot: snap_company
- Mount point: /srv/stratis-data

## Virtual Data Optimizer (VDO)

Created an LVM-managed VDO volume:

    lvcreate --type vdo -L 5G -V 15G -n lv_vdo vg_company/vdo_pool

Formatted the volume with XFS and configured persistent mounting.

### Final Configuration
- Volume group: vg_company
- VDO pool: vdo_pool
- Logical volume: lv_vdo
- Physical capacity: 5 GiB
- Logical capacity: 15 GiB
- Mount point: /srv/vdo-data

## Optimization Tests

| Test | Result |
|---|---|
| Deduplication | Passed |
| Zero-block elimination | Passed |
| Compression | Passed |
| Persistent mount using mount -a | Passed |

Observed physical utilization: 62%.
Observed space savings: 93% with synthetic test data.

## Troubleshooting

- Resolved VDO monitoring permission requirements.
- Corrected LVM selection syntax using segtype=vdo-pool.
- Verified fstab with zero errors.
- Tested persistent mounting without rebooting.

## Integrated Project

Extended the existing Enterprise Storage Management project
with Stratis and VDO monitoring, capacity alerts,
mount verification and hourly systemd automation.

[View Project](../../../projects/enterprise-storage-management/)

## Status

Completed.
