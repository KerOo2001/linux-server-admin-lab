# Linux System Administration Lab

![RHEL](https://img.shields.io/badge/RHEL-9.8-EE0000?logo=redhat)
![Bash](https://img.shields.io/badge/Bash-Scripting-4EAA25?logo=gnubash)
![VMware](https://img.shields.io/badge/VMware-Workstation-607078?logo=vmware)
![RHCSA](https://img.shields.io/badge/RHCSA-Skills_Development-orange)

A hands-on Linux system administration portfolio focused on infrastructure management, automation, security, storage, and practical troubleshooting using Red Hat Enterprise Linux.

This repository documents my technical development toward Linux System Administration and DevOps roles while developing skills aligned with RHCSA exam objectives.

## Start here

- [Troubleshooting casebook](TROUBLESHOOTING.md): Apache/SELinux HTTP 403, an EXT4 mount failure, and LVM capacity alerts.
- [Enterprise Storage Management & Automation](projects/enterprise-storage-management/): Bash/AWK, LVM, systemd and journald.
- [SELinux security lab](labs/rh134/ch05-managing-selinux-security/): reproduced an access denial and verified recovery while keeping SELinux enforcing.

**Environment:** RHEL 9.8 on VMware Workstation. All work is lab practice, not production experience.

### Evidence from the labs

- [Storage monitoring: three original terminal screenshots](projects/enterprise-storage-management/README.md#lab-evidence--28-december-2026) (LVM warnings, systemd timer, journal and filesystem checks).
- [SELinux: original command/output excerpts and formatted transcript](labs/rh134/ch05-managing-selinux-security/TERMINAL-EVIDENCE.md) (HTTP 200, HTTP 403, AVC denial, rollback to HTTP 200).

## Featured Projects

| Project | Technologies | Description |
|---|---|---|
| [Enterprise Storage Management & Automation](projects/enterprise-storage-management/) | Bash, AWK, LVM, systemd | Automated storage monitoring, capacity alerts, and journal logging |
| [Storage Health Check](labs/rh134/ch06-managing-basic-storage/) | Bash, AWK, XFS, EXT4 | Filesystem monitoring, swap inspection, fstab validation, and disk usage alerts |
| [Server Monitoring Scripts](labs/rh134/ch01-bash-scripting/) | Bash, systemd | System reporting and service availability checks |
| [Task Scheduling and Automation](labs/rh134/ch02-scheduling-future-tasks/) | Cron, Anacron, systemd | Scheduled system administration and monitoring tasks |
| [System Performance Tuning](labs/rh134/ch03-tuning-system-performance/) | TuneD, Linux | System performance management and custom tuning profiles |
| [Access Control Management](labs/rh134/ch04-controlling-access-with-acls/) | ACLs, Linux Permissions | Granular filesystem access control and permission inheritance |
| [SELinux Security Lab](labs/rh134/ch05-managing-selinux-security/) | SELinux, Apache | Persistent security contexts and access denial troubleshooting |

## Technical Skills

### Linux System Administration

- User and group management
- Filesystem permissions and ownership
- Process and service management
- Systemd service administration
- SSH configuration and troubleshooting
- Network configuration
- Software package management
- System logging and diagnostics
- File archiving and transfer

### Storage Management

- Logical Volume Management (LVM)
- Physical and logical volume administration
- Volume group capacity management
- XFS and EXT4 filesystem resizing
- LVM-based swap management
- Automated LVM capacity monitoring

- GPT and MBR partition management
- XFS, EXT4, and VFAT filesystems
- Persistent filesystem mounting using UUIDs
- Fstab configuration and validation
- Swap partitions and swap files
- Swap priority management
- Filesystem usage monitoring
- Storage troubleshooting

### Automation and Performance

- Bash scripting
- AWK-based text processing
- Conditional statements and loops
- Exit status handling
- Automated service monitoring
- Disk usage threshold alerts
- Cron and Anacron
- Systemd timers and temporary files
- TuneD performance profiles
- Process priority management

### Security and Access Management

- Standard Linux permissions
- SUID, SGID, and Sticky Bit
- Access Control Lists (ACLs)
- Default ACLs and permission inheritance
- SELinux operating modes
- SELinux file and process contexts
- Persistent SELinux context rules
- AVC denial troubleshooting

### Web Server Administration

- Apache HTTP Server configuration
- Custom DocumentRoot configuration
- HTTP response testing using curl
- HTTP 403 troubleshooting
- Configuration validation
- Configuration backup and rollback

## Learning Progress

| Course | Status |
|---|---|
| RH124 - Red Hat System Administration I | Completed |
| RH134 - Red Hat System Administration II | In Progress |
| RHCSA Exam Objectives | In Progress |

## RH124 - System Administration I

| Chapter | Lab Documentation |
|---|---|
| CH01–CH06 | [Linux Foundations](labs/rh124/ch01-ch06-foundations-lab.md) |
| CH07–CH08 | [Access and Process Management](labs/rh124/ch07-ch08-access-processes-lab.md) |
| CH09 | [Services and Daemons](labs/rh124/ch09-services-daemons-lab.md) |
| CH10 | [Configuring and Securing SSH](labs/rh124/ch10-ssh-lab.md) |
| CH11 | [System Logging](labs/rh124/ch11-logging-lab.md) |
| CH12 | [Networking](labs/rh124/ch12-networking-lab.md) |
| CH13 | [Archiving and Transferring Files](labs/rh124/ch13-archiving-transferring-files-lab.md) |
| CH14 | [Software Package Management](labs/rh124/ch14-software-packages-lab.md) |
| Additional Lab | [Local Users and Groups](users-groups.md) |

## RH134 - System Administration II

| Chapter | Lab Documentation | Status |
|---|---|---|
| CH01 | [Bash Scripting](labs/rh134/ch01-bash-scripting/) | Practiced |
| CH02 | [Scheduling Future Tasks](labs/rh134/ch02-scheduling-future-tasks/) | Completed |
| CH03 | [Tuning System Performance](labs/rh134/ch03-tuning-system-performance/) | Completed |
| CH04 | [Controlling Access with ACLs](labs/rh134/ch04-controlling-access-with-acls/) | Completed |
| CH05 | [Managing SELinux Security](labs/rh134/ch05-managing-selinux-security/) | Practiced |
| CH06 | [Managing Basic Storage](labs/rh134/ch06-managing-basic-storage/) | Completed |
| CH07 | [Managing Logical Volumes](labs/rh134/ch07-managing-logical-volumes/) | Completed |
| CH08 | [Implementing Advanced Storage Features](labs/rh134/ch08-implementing-advanced-storage/) | Completed |

## Practical Troubleshooting Scenarios

- Diagnosing missing filesystem mounts.
- Validating persistent storage configurations after reboot.
- Monitoring filesystem usage and generating alerts.
- Verifying active swap configurations and priorities.
- Troubleshooting Linux permissions and access control.
- Diagnosing Apache HTTP 403 errors caused by SELinux.
- Analyzing SELinux AVC audit logs.
- Managing system performance and process priorities.
- Restoring service configurations after testing.

## Integrated Projects

- [Enterprise Linux Storage Management & Automation](projects/enterprise-storage-management/)
  - Automated LVM, Stratis and VDO monitoring, capacity alerts, systemd timers, and journal logging.


## Lab Environment

| Component | Technology |
|---|---|
| Operating System | Red Hat Enterprise Linux 9.8 |
| Hypervisor | VMware Workstation |
| Host Operating System | Windows 11 |
| Shell | Bash |
| Remote Administration | OpenSSH, MobaXterm |
| Web Server | Apache HTTP Server |
| Version Control | Git and GitHub |
| Documentation | Markdown |

## Learning Methodology

Requirements → Analysis → Implementation → Validation → Troubleshooting → Documentation

Each lab focuses on practical implementation, configuration validation, troubleshooting, and technical documentation.

The scripts and configurations in this repository are developed and tested in a virtualized learning environment and are not presented as production-ready solutions.

## Career Focus

- Linux System Administration
- Infrastructure and Technical Support
- IT Automation
- DevOps Engineering

## Last Updated

January 2, 2027
