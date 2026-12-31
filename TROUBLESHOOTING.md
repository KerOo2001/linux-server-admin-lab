# Troubleshooting casebook

Three cases from my RHEL 9.8 VMware lab. These are actual lab observations, not production incidents.

## 1. Apache returns HTTP 403 while the service is running

**Problem:** Apache was active, but a request to the custom DocumentRoot at `/virtual` returned HTTP 403.

**Diagnostics:**
```bash
getenforce
systemctl is-active httpd
ls -ldZ /virtual
ls -lZ /virtual
curl -i http://localhost/
sudo ausearch -m AVC -ts recent
ps -eZ | grep httpd
```
**Observed:** HTTP 403 Forbidden. The AVC record identified `httpd_t` accessing `/virtual/index.html` with target type `default_t`; permission `getattr` was denied. SELinux was enforcing.

**Cause:** Removing the persistent file-context rule and restoring the default labels made the web content inaccessible to Apache.

**Resolution and verification:** Earlier, applying a persistent `httpd_sys_content_t` rule using `semanage fcontext` and `restorecon` allowed the custom site to return HTTP 200. After deliberately reproducing the denial, I restored the backed-up Apache configuration, checked it with `httpd -t`, restarted Apache, and verified HTTP 200 at the original test endpoint. SELinux stayed enforcing.

[Full SELinux lab](labs/rh134/ch05-managing-selinux-security/)

## 2. An existing logical volume does not mount by its mount point

**Problem:** After resizing an EXT4 test volume, `mount /srv/lvm-test` failed.

**Diagnostics:**
```bash
mount /srv/lvm-test
df -hT /srv/lvm-test
vgs
lvs
```
**Observed error:**
```text
mount: /srv/lvm-test: can't find in /etc/fstab.
```
The first `df` output showed the root filesystem rather than the test volume.

**Cause:** The mount point was not associated with a device in `/etc/fstab`. The LV itself existed.

**Resolution and verification:**
```bash
mount /dev/vg_company/lv_test /srv/lvm-test
df -hT /srv/lvm-test
```
The second `df` output showed `/dev/mapper/vg_company-lv_test`, EXT4, 2.0G total and 1.9G available at `/srv/lvm-test`. This verified the manual mount. For persistent mounting, the next step is to check the filesystem UUID and fstab entry with `blkid` and `findmnt --verify`.

[Full LVM lab](labs/rh134/ch07-managing-logical-volumes/)

## 3. LVM capacity warning despite available filesystem space

**Problem:** The storage health check reported low unallocated capacity in two VGs despite monitored filesystems being below 80% usage.

**Diagnostics:**
```bash
df -hT
pvs
vgs
lvs
systemctl status storage-health.service
systemctl status storage-health.timer
journalctl -u storage-health.service
```
**Observed:** `rhel` had 0% free VG capacity and `vg_company` had 13.27% free VG capacity. Manual systemd service execution completed with exit status 0 and journal logging was verified.

**Cause:** Free space inside an existing filesystem is not the same as unallocated LVM extents.

**Resolution:** I used separate thresholds: 80% filesystem usage and below 15% free VG capacity. The script, manual execution, systemd service and timer activation were validated. Scheduled execution had not yet been observed at the time of the project report.

[Storage monitoring project](projects/enterprise-storage-management/)

## Evidence

These observations come from original lab notes and project validation.

- [SELinux command and output excerpts](labs/rh134/ch05-managing-selinux-security/TERMINAL-EVIDENCE.md), with a clearly labeled formatted transcript graphic.
- [Storage monitoring: three original terminal screenshots](projects/enterprise-storage-management/README.md#lab-evidence--28-december-2026), including the 31 December follow-up.

