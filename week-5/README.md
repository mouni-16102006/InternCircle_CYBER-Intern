# Week 5 — Linux Permissions and Hardening Lab

**Project 05 (`InternCircle` Cybersecurity Internship)**  
**Focus:** Practising Linux users, groups, and least-privilege permissions inside a disposable virtual machine (VM), reviewing running services and updates, configuring UFW firewall safely (allowing SSH before enabling), and hardening SSH without risking host systems.

## Deliverables

| Deliverable | Markdown (View on GitHub) | Print / Visual Version |
| :--- | :--- | :--- |
| **Linux Permissions & Hardening Lab Report** | [`linux-permissions-hardening-lab-report.md`](./linux-permissions-hardening-lab-report.md) | [`linux-permissions-hardening-lab-report.pdf`](./linux-permissions-hardening-lab-report.pdf) |
| **Lessons Learned** | [`lessons-learned.md`](./lessons-learned.md) | [`lessons-learned.pdf`](./lessons-learned.pdf) |
| **Reproducible VM Lab Script** | [`scripts/run_hardening_lab.sh`](./scripts/run_hardening_lab.sh) | Run inside Ubuntu Server VM after taking a snapshot |
| **Visual Reference Diagrams & Screenshot Slots** | [`screenshots/`](./screenshots/) | [`permissions-and-777-risk-diagram.png`](./screenshots/permissions-and-777-risk-diagram.png) · [`ufw-and-ssh-hardening-workflow.png`](./screenshots/ufw-and-ssh-hardening-workflow.png) |

## Visual Reference Preview

![Linux Permissions Reference Diagram](./screenshots/permissions-and-777-risk-diagram.png)

## Requirements & Safety Checklist

- [x] **VM-first safety workflow:** Take a VM snapshot before changing SSH or firewall settings; never run lab commands on a primary PC
- [x] **Users, groups & file permissions:** Practise `groupadd`, `useradd`, `chown`, and least-privilege `chmod` (`750`, `640`, `700`, `600`)—never `chmod 777`
- [x] **Updates, services & UFW firewall:** Patch packages, audit listening ports (`ss -tulnp`), allow `OpenSSH` **before** `ufw enable`, and check `ufw status verbose`
- [x] **SSH hardening & config test:** Back up `/etc/ssh/sshd_config`, disable root login (`PermitRootLogin no`), test with `sshd -t`, and reload safely
- [x] **Lab report, commands, results & lessons learned** prepared with a reproducible Bash script ([`scripts/run_hardening_lab.sh`](./scripts/run_hardening_lab.sh)) ready to capture live VM terminal screenshots
