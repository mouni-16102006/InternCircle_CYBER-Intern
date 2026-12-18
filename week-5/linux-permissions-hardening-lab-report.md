# Linux Permissions and Hardening Lab Report

**Author:** Mounisha P | **Program:** InternCircle Cybersecurity Internship — Week 5 (Project 05)  
**Target Lab Environment:** Disposable Linux Virtual Machine (e.g., Ubuntu Server 24.04 LTS in VirtualBox / VMware)

> **Important Environment & Safety Disclosure:**
> 1. On **18 December 2026**, checking this Windows host (`wsl --status`, `VBoxManage`, `VMware`, `docker`, `multipass`) confirmed **no Linux VM or WSL distribution is currently installed** on this PC. Rather than fabricating fake terminal screenshots, this report documents the complete lab procedure, exact commands, expected safe outputs, visual reference diagrams, and a reproducible Bash script ([`scripts/run_hardening_lab.sh`](./scripts/run_hardening_lab.sh)) to run inside your own Linux VM.
> 2. **Always take a VM snapshot before changing SSH or firewall settings**, and **never run these commands on a host computer you cannot afford to break**.

---

## 1. Lab Setup & Pre-Change VM Snapshot

Before modifying any user, firewall, or SSH configuration:
1. Create a fresh **Ubuntu Server LTS** virtual machine (2 GB RAM, 20 GB virtual disk, NAT or Host-Only adapter).
2. Power on, update the base OS, and take a clean VM snapshot named **`Pre-Hardening Baseline`** (`Machine -> Take Snapshot` in VirtualBox or `VM -> Snapshot -> Take Snapshot` in VMware).
3. Record baseline system details:
   ```bash
   uname -a
   cat /etc/os-release
   whoami && id
   ```

---

## 2. Users, Groups & Least-Privilege Permissions

![Linux Permissions Reference Diagram](./screenshots/permissions-and-777-risk-diagram.png)

### Commands Executed in VM
```bash
# 1. Create a dedicated group and non-root lab user
sudo groupadd -f cyberinterns
sudo useradd -m -s /bin/bash -G cyberinterns intern_demo

# 2. Create a shared project directory with least-privilege ownership
sudo mkdir -p /srv/intern_lab
sudo chown root:cyberinterns /srv/intern_lab
sudo chmod 750 /srv/intern_lab

# 3. Create a team file readable only by owner & group (blocked for others)
echo "InternCircle Week 5 Lab: Least privilege only." | sudo tee /srv/intern_lab/team_notes.txt >/dev/null
sudo chown intern_demo:cyberinterns /srv/intern_lab/team_notes.txt
sudo chmod 640 /srv/intern_lab/team_notes.txt

# 4. Verify membership and permissions
id intern_demo
ls -ld /srv/intern_lab
ls -l /srv/intern_lab/team_notes.txt
```

### Expected Safe Results & Explanation
* `id intern_demo` shows `intern_demo` belongs to primary group `intern_demo` and supplementary group `cyberinterns`.
* `ls -ld /srv/intern_lab` outputs `drwxr-x--- root cyberinterns` (`750`): `root` has full access, `cyberinterns` members can list/enter, and **all other users have zero access (`---`)**.
* `ls -l /srv/intern_lab/team_notes.txt` outputs `-rw-r----- intern_demo cyberinterns` (`640`): `intern_demo` can read/write, `cyberinterns` can read only, and **others have no access**.
* **Why `chmod 777` is never used:** `777` (`rwxrwxrwx`) grants read, write, and execute rights to *every* local account and compromised service on the machine. Anyone could modify scripts, plant malicious commands, or cause OpenSSH to reject `~/.ssh/authorized_keys` (SSH strictly requires `700` on `~/.ssh` and `600` on `authorized_keys`).

---

## 3. System Updates & Service Minimization

### Commands Executed in VM
```bash
# 1. Refresh package index and install security updates
sudo apt update && sudo apt upgrade -y

# 2. Inspect listening network ports and enabled services
ss -tulnp
systemctl list-unit-files --state=enabled

# 3. Example: disable an unneeded legacy/demo service if present (only if unused)
# sudo systemctl disable --now avahi-daemon
```

### Expected Results & Explanation
* `apt upgrade` patches known package and kernel vulnerabilities.
* `ss -tulnp` lists every active TCP/UDP listener and the process bound to it, letting us verify that only intended services (such as `sshd` on port `22`) are listening.

---

## 4. Firewall Configuration with UFW & SSH Hardening

![Safe VM Hardening Workflow](./screenshots/ufw-and-ssh-hardening-workflow.png)

### A. UFW Firewall Setup (Allow SSH *Before* Enabling!)
```bash
# Check baseline UFW status first
sudo ufw status verbose

# Set safe default policies
sudo ufw default deny incoming
sudo ufw default allow outgoing

# CRITICAL: Allow SSH BEFORE enabling UFW so remote sessions do not lock out!
sudo ufw allow OpenSSH

# Enable firewall and verify active rules
sudo ufw --force enable
sudo ufw status verbose
```
**Expected Output (`sudo ufw status verbose`):**
* `Status: active`
* `Default: deny (incoming), allow (outgoing), disabled (routed)`
* `22/tcp (OpenSSH) ALLOW IN Anywhere`

### B. SSH Daemon Review & Hardening
```bash
# 1. Always back up sshd_config before editing
sudo cp /etc/ssh/sshd_config /etc/ssh/sshd_config.bak

# 2. Inspect effective SSH settings
sudo sshd -T | grep -E '^(permitrootlogin|passwordauthentication|pubkeyauthentication|maxauthtries|x11forwarding)'

# 3. Recommended hardening settings in /etc/ssh/sshd_config.d/99-hardening.conf
#    (Enable PasswordAuthentication no ONLY AFTER verifying SSH key login works!)
cat <<'EOF' | sudo tee /etc/ssh/sshd_config.d/99-hardening.conf
PermitRootLogin no
PubkeyAuthentication yes
PasswordAuthentication no
MaxAuthTries 3
X11Forwarding no
EOF

# 4. Validate syntax BEFORE reloading SSH!
sudo sshd -t && sudo systemctl reload ssh
```

**Why each SSH setting matters:**
* `PermitRootLogin no`: Blocks direct remote login as `root`, forcing attackers to guess both a standard username and satisfy key authentication—and creating an audit trail via `sudo`.
* `PubkeyAuthentication yes` + `PasswordAuthentication no` *(after testing keys)*: Stops automated password brute-force bots.
* `MaxAuthTries 3` & `X11Forwarding no`: Limits guessing attempts per connection and turns off unneeded graphical forwarding.
* `sudo sshd -t`: Catches typos before reloading `ssh` so you do not break remote access.

---

## 5. Lab Verification Checklist (Screenshots to Capture in Your VM)

After running [`scripts/run_hardening_lab.sh`](./scripts/run_hardening_lab.sh) inside your Ubuntu Server VM, save two screenshots into `week-5/screenshots/`:
1. `vm-permissions-status.png` — terminal output of `id intern_demo`, `ls -ld /srv/intern_lab`, and `ls -l /srv/intern_lab/team_notes.txt`
2. `vm-ufw-ssh-status.png` — terminal output of `sudo ufw status verbose` and `sudo sshd -T | grep -E 'permitrootlogin|passwordauthentication'`

---

*See [`lessons-learned.md`](./lessons-learned.md) for the summary of key takeaways and safety lessons.*
