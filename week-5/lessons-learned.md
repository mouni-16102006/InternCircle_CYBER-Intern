# Week 5 — Lessons Learned: Linux Permissions & Server Hardening

**Author:** Mounisha P | **Program:** InternCircle Cybersecurity Internship — Week 5 (Project 05)

---

## 1. Snapshots & Safe Testing Always Come First
* Changing firewall (`ufw`) or SSH (`sshd_config`) rules can lock you out of a server in one command. Taking a **VM snapshot** before making changes—and working inside a disposable virtual machine rather than a daily-use host—makes mistakes completely reversible.

## 2. Why `chmod 777` Is Never an Acceptable "Quick Fix"
* Using `chmod 777` (`rwxrwxrwx`) gives every local account and compromised background process full read, write, and execute power over a file or directory.
* It breaks OpenSSH's built-in security checks (SSH refuses keys inside `777` folders) and hides poor ownership design.
* **The right way:** Create a dedicated group (`groupadd`), assign clean ownership (`chown user:group`), and apply least privilege (`750` for shared folders, `640` for shared read-only files, `700`/`600` for private SSH keys).

## 3. Rule Order Matters in Firewalls
* Enabling `ufw` with a `default deny incoming` policy **before** allowing `OpenSSH` (`port 22`) immediately cuts off remote SSH sessions.
* Allowing `OpenSSH` first, then running `ufw enable` and confirming with `ufw status verbose`, prevents accidental lockouts while blocking every unneeded inbound port.

## 4. Test Configuration Syntax Before Reloading Services
* Backing up `/etc/ssh/sshd_config` (`cp ... .bak`) and running `sudo sshd -t` catches syntax errors *before* reloading the SSH service.
* Likewise, keeping an active session open while testing `PasswordAuthentication no` in a second terminal ensures SSH key login genuinely works before locking out passwords.

## 5. Attack Surface Reduction Starts with Updates & `ss -tulnp`
* Running `apt update && apt upgrade` closes known software flaws, while `ss -tulnp` and `systemctl list-unit-files --state=enabled` reveal exactly which services are listening on the network so unnecessary daemons can be stopped.

## 6. Documenting Every Command Makes Security Repeatable
* Keeping a written log (and a clean shell script like `scripts/run_hardening_lab.sh`) makes it easy to repeat hardening consistently, hand work over to a team, and trace what changed if something stops working.
