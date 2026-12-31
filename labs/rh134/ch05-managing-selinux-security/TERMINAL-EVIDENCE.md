# SELinux troubleshooting: original terminal excerpts

**Lab date:** 29 November 2026 | RHEL 9 | Apache HTTP Server

These are selected command/output excerpts copied from my original terminal messages recorded during the lab. Long output, including the HTTP error page body, and unrelated audit fields have been omitted. The accompanying graphic is a formatted transcript, not an original screenshot or a fresh execution.

## 1. Custom document root working (before recreating the denial)

```text
[kero-user@Server ~]$ systemctl is-active httpd
active
[kero-user@Server ~]$ curl -i http://localhost/
HTTP/1.1 200 OK
Date: Sun, 29 Nov 2026 01:48:20 GMT
Server: Apache/2.4.62 (Red Hat Enterprise Linux)
Welcome to my new Apache website
```

## 2. Reproducing the denial after restoring default labels

```text
[kero-user@Server ~]$ sudo restorecon -Rv /virtual/
Relabeled /virtual from unconfined_u:object_r:httpd_sys_content_t:s0 to unconfined_u:object_r:default_t:s0
Relabeled /virtual/index.html from unconfined_u:object_r:httpd_sys_content_t:s0 to unconfined_u:object_r:default_t:s0
[kero-user@Server ~]$ curl -i http://localhost/
HTTP/1.1 403 Forbidden
Date: Sun, 29 Nov 2026 01:51:37 GMT
Server: Apache/2.4.62 (Red Hat Enterprise Linux)
```

## 3. Identifying SELinux as the cause

```text
[kero-user@Server ~]$ systemctl is-active httpd
active
[kero-user@Server ~]$ sudo ausearch -m AVC -ts recent
time->Sun Nov 29 03:51:37 2026
type=AVC msg=audit(1795917097.423:2996): avc:  denied  { getattr } for  pid=7288 comm="httpd" path="/virtual/index.html" dev="dm-0" ino=53528806 scontext=system_u:system_r:httpd_t:s0 tcontext=unconfined_u:object_r:default_t:s0 tclass=file permissive=0
```

The Apache service remained active; the enforced SELinux policy denied access to a file labeled `default_t`.

## 4. Rollback and verification of the original test endpoint

```text
[kero-user@Server ~]$ sudo cp /etc/httpd/conf/httpd.conf.bak /etc/httpd/conf/httpd.conf
[kero-user@Server ~]$ sudo httpd -t
Syntax OK
[kero-user@Server ~]$ sudo systemctl restart httpd
[kero-user@Server ~]$ curl -i http://localhost/selinux-lab.html
HTTP/1.1 200 OK
Date: Sun, 29 Nov 2026 01:55:12 GMT
Server: Apache/2.4.62 (Red Hat Enterprise Linux)
Hello SELinux
```

The recovery verified the original test endpoint after restoring the original Apache configuration. It does not establish that the custom endpoint was repaired after the deliberate denial.

## Formatted transcript

![Formatted excerpts from the 29 November SELinux lab](selinux-terminal-evidence-2026-11-29.png)

