# RH134 - Chapter 05: Managing SELinux Security

## Lab Environment

- Operating System: Red Hat Enterprise Linux 9
- Hostname: Server.kero
- Web Server: Apache HTTP Server
- SELinux Policy: Targeted
- SELinux Mode: Enforcing

## Lab Objectives

- Inspect SELinux file and process contexts.
- Add and delete persistent file context rules.
- Apply SELinux contexts using restorecon.
- Configure a custom Apache DocumentRoot.
- Troubleshoot SELinux access denials.
- Restore the original Apache configuration.

## 1. Check SELinux Status

```bash
getenforce
sestatus
```

## 2. Create a Custom Web Directory

```bash
sudo mkdir /virtual
echo "Welcome to my new Apache website" | sudo tee /virtual/index.html
ls -ldZ /virtual
ls -lZ /virtual
```

Initial SELinux type: `default_t`

## 3. Add a Persistent File Context Rule

```bash
sudo semanage fcontext -a -t httpd_sys_content_t '/virtual(/.*)?'
sudo semanage fcontext -l | grep '^/virtual'
```

Adding a rule does not immediately change existing file labels.

## 4. Apply the SELinux Context

```bash
sudo restorecon -Rv /virtual
ls -ldZ /virtual
ls -lZ /virtual
```

New SELinux type: `httpd_sys_content_t`

## 5. Configure Apache

Back up the configuration:

```bash
sudo cp /etc/httpd/conf/httpd.conf /etc/httpd/conf/httpd.conf.bak
```

Update the Apache configuration:

```apache
DocumentRoot "/virtual"
<Directory "/virtual">
```

Validate and restart:

```bash
sudo httpd -t
sudo systemctl restart httpd
systemctl is-active httpd
curl -i http://localhost/
```

Result: HTTP 200 OK

## 6. Delete the File Context Rule

```bash
sudo semanage fcontext -d '/virtual(/.*)?'
sudo semanage fcontext -l | grep '^/virtual'
sudo restorecon -Rv /virtual
```

The SELinux type returned to `default_t`.

## 7. Reproduce an Access Denial

```bash
curl -i http://localhost/
```

Result: HTTP 403 Forbidden

Apache remained active, but SELinux denied access.

## 8. Troubleshoot SELinux

```bash
systemctl is-active httpd
sudo ausearch -m AVC -ts recent
ps -eZ | grep httpd
```

Observed AVC denial:

- Process: httpd
- Source type: httpd_t
- Target type: default_t
- Target file: /virtual/index.html
- Denied permission: getattr
- Permissive: 0

## 9. Restore Apache Configuration

```bash
sudo cp /etc/httpd/conf/httpd.conf.bak /etc/httpd/conf/httpd.conf
sudo httpd -t
sudo systemctl restart httpd
curl -i http://localhost/selinux-lab.html
```

Result: HTTP 200 OK

## 10. Additional Practical Exercise

Practiced persistent SELinux context management using:

`/home/kero-user/company-web`

Successfully changed the file type from `user_home_t` to
`httpd_sys_content_t`, then removed the custom rule and
restored the original context.

## Terminal evidence

[Original command/output excerpts from 29 November 2026](TERMINAL-EVIDENCE.md) document HTTP 200, the reproduced HTTP 403, the SELinux AVC denial, and HTTP 200 after rollback.

![SELinux troubleshooting transcript: original lab output excerpts, formatted for readability](selinux-terminal-evidence-2026-11-29.png)

## Key Takeaways

| Command | Purpose |
|---------|---------|
| getenforce | Check SELinux mode |
| ls -lZ | Inspect file contexts |
| ls -ldZ | Inspect directory context |
| chcon | Change the current context |
| semanage fcontext -a | Add a persistent rule |
| semanage fcontext -d | Delete a rule |
| semanage fcontext -l | List rules |
| restorecon -Rv | Apply configured contexts |
| ps -eZ | Inspect process contexts |
| ausearch -m AVC | Investigate SELinux denials |

## Conclusion

Successfully configured, tested, and troubleshot SELinux file
contexts while keeping SELinux in Enforcing mode.

Lab completed on November 29, 2026.

