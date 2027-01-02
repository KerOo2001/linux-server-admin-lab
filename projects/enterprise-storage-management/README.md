# Enterprise Linux Storage Management & Automation

## Overview

A Linux storage monitoring and automation project
implemented on Red Hat Enterprise Linux 9.

## Features

- Filesystem capacity monitoring.
- Swap usage reporting.
- Fstab configuration verification.
- LVM inventory (PV, VG, and LV).
- Filesystem usage alerts at 80%.
- VG free capacity alerts below 15%.
- Automated hourly checks using systemd timers.
- Centralized logging through journald.
- Bash strict mode for failure detection.

## Project Structure

- storage-health.sh
- storage-health.service
- storage-health.timer

## Validation Results

- Bash syntax validation: Passed.
- Manual execution: Passed.
- Systemd service execution: Passed.
- Timer activation: Passed.
- Journal logging: Passed.
- Exit status: 0.

## Findings

- All monitored filesystems are below 80% usage.
- rhel VG: 0% unallocated capacity.
- vg_company VG: 13.27% unallocated capacity.
- Fstab: 0 errors and 7 warnings.

## Limitations

- Alerts are recorded locally in the system journal.
- External notifications are not configured.
- Scheduled execution has not yet been observed.

## Technologies

RHEL 9 | Bash | LVM | XFS | EXT4 | systemd | Git

## Lab evidence — 28 December 2026

![Original terminal capture: LVM capacity warnings, successful service execution, and next scheduled systemd timer](storage-health-validation.png)

This cropped screenshot is from the actual RHEL 9.8 VMware lab. It shows VG and LV inventory, 0% and 13.27% free VG capacity warnings, the service result `success` with exit status 0, and the next scheduled timer occurrence. It does not establish that the scheduled run had already executed.

## Follow-up validation — 31 December 2026

![SELinux context, enabled storage timer and historical journal output](timer-journal-selinux-2026-12-31.png)

The timer was enabled and active (waiting) at 16:27 EET, with the next trigger scheduled at 17:00. The journal displays retained output from the 28 December run. The SELinux check shows `/virtual/index.html` labeled `httpd_sys_content_t`; `ausearch -m AVC -ts recent` returned no matches at the time of capture. This is a current-state check, not a screenshot of the earlier 403 or denial.

![Current filesystem and LVM inventory](filesystem-lvm-2026-12-31.png)

The live `df -hT` and `lvs` output shows `/srv/company-data` mounted as XFS on a 5 GiB LV (68 MiB used), a 2 GiB test LV and a 1 GiB swap LV. The top portion of the terminal retains 28 December's journal output, when the 10 GiB data LV was still present. The current and historical sizes are deliberately distinguished.
## Advanced Storage Monitoring (RH134 - Chapter 08)

### New Features
- Stratis pool, filesystem, snapshot and block device monitoring.
- Stratis service status verification.
- VDO physical capacity monitoring.
- VDO capacity alerts at 80% utilization.
- Compression and deduplication status reporting.
- Persistent mount verification.
- Automated hourly monitoring using systemd timers.

### Lab Results
- Stratis pool capacity: 7 GiB.
- VDO physical capacity: 5 GiB.
- VDO logical capacity: 15 GiB.
- VDO physical utilization: 62%.
- Observed space savings: 93% with test data.
- Compression and deduplication: enabled.
- Storage monitoring service: successfully tested.

### Troubleshooting
- Corrected LVM selection syntax using segtype=vdo-pool.
- Resolved VDO monitoring permission requirements using root privileges.
- Verified persistent mounts without rebooting.

