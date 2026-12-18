#!/usr/bin/env bash
# InternCircle Cybersecurity Internship — Week 5: Linux Permissions & Hardening Lab
# Run ONLY inside a disposable Linux VM (e.g. Ubuntu Server in VirtualBox) AFTER taking a VM snapshot!
# Usage: sudo bash run_hardening_lab.sh

set -euo pipefail

if [[ "$(uname -s)" != "Linux" ]]; then
  echo "ERROR: Run this script inside your Linux virtual machine only." >&2
  exit 1
fi

if [[ "${EUID}" -ne 0 ]]; then
  echo "ERROR: Please run with sudo (e.g., sudo bash run_hardening_lab.sh)." >&2
  exit 1
fi

echo "=== 1. SYSTEM & KERNEL CHECK ==="
uname -a
cat /etc/os-release | grep -E '^(NAME|VERSION)=' || true

echo ""
echo "=== 2. USERS, GROUPS & LEAST-PRIVILEGE PERMISSIONS LAB ==="
groupadd -f cyberinterns
id -u intern_demo >/dev/null 2>&1 || useradd -m -s /bin/bash -G cyberinterns intern_demo
mkdir -p /srv/intern_lab
chown root:cyberinterns /srv/intern_lab
chmod 750 /srv/intern_lab

cat <<'EOF' > /srv/intern_lab/team_notes.txt
InternCircle Week 5 Lab: Never use chmod 777; use least-privilege group permissions.
EOF
chown intern_demo:cyberinterns /srv/intern_lab/team_notes.txt
chmod 640 /srv/intern_lab/team_notes.txt

echo "User/Group membership:"
id intern_demo
echo "Directory and file permissions (Screenshot 1 target):"
ls -ld /srv/intern_lab
ls -l /srv/intern_lab/team_notes.txt

echo ""
echo "=== 3. PACKAGE UPDATES & LISTENING SERVICES ==="
apt-get update -y
apt-get list --upgradable 2>/dev/null | head -n 15 || true
echo "Listening network sockets (ss -tulnp):"
ss -tulnp || true

echo ""
echo "=== 4. UFW FIREWALL CONFIGURATION (ALLOW SSH FIRST!) ==="
if command -v ufw >/dev/null 2>&1; then
  ufw default deny incoming
  ufw default allow outgoing
  ufw allow OpenSSH
  ufw --force enable
  echo "UFW status (Screenshot 2 target):"
  ufw status verbose
else
  echo "ufw not installed. Install with: sudo apt-get install -y ufw"
fi

echo ""
echo "=== 5. SSH CONFIGURATION CHECK (READ-ONLY VERIFICATION) ==="
if command -v sshd >/dev/null 2>&1; then
  sshd -t && echo "sshd config syntax OK"
  sshd -T | grep -E '^(permitrootlogin|passwordauthentication|pubkeyauthentication|maxauthtries|x11forwarding)' || true
else
  echo "openssh-server not installed."
fi
