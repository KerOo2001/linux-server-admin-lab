# CH07 - Managing Logical Volumes

## Objectives

- Understand LVM architecture: PV, VG, LV, PE and LE.
- Create and manage physical and logical volumes.
- Configure persistent filesystem mounts.
- Extend XFS and EXT4 filesystems.
- Safely reduce EXT4 logical volumes.
- Extend available storage using additional disks.
- Create and activate LVM-based swap.
- Analyze LVM allocation and disk failure risks.

## Practical Environment

- RHEL 9.8 on VMware.
- Volume Group: vg_company.
- Physical Volumes: /dev/sdb, /dev/sdc, /dev/sdd.

| Logical Volume | Size | Type |
|---|---|---|
| lv_data | 10 GiB | XFS |
| lv_test | 2 GiB | EXT4 |
| lv_swap | 1 GiB | Swap |

## Key Commands

pvcreate, vgcreate, vgextend, lvcreate,
lvextend, lvreduce, resize2fs, xfs_growfs,
pvs, vgs, lvs, lvdisplay, mkswap, swapon.

## Key Lessons

- XFS supports growth but not shrinking.
- EXT4 shrinking requires an unmounted filesystem.
- Linear LVM does not provide disk redundancy.
- VG free capacity differs from filesystem free space.

## Integrated Project

[Enterprise Storage Management & Automation](../../../projects/enterprise-storage-management)
