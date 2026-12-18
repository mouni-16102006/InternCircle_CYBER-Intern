# Biggest Risk Found & Remaining Actions

**Author:** Mounisha P | **Program:** InternCircle Cybersecurity Internship — Week 4 (Project 04)  
**Date of Baseline Inspection:** 18 December 2026

---

## 1. Short Note on the Biggest Risk Found

Based on the read-only baseline check of the primary Windows 11 Pro laptop (`Build 22631`) on **18 December 2026**, the biggest directly observed risk is **stale operating system patching combined with missing offline local backups**:

* **Overdue OS Updates:** The most recent installed Windows hotfix recorded (`KB5066133`) is dated **February 27, 2026**—more than **nine months old**. Unpatched operating systems leave known security flaws open to malware, browser exploits, and ransomware even when the host firewall is turned on.
* **Single-Layer Backup Exposure:** While the OneDrive folder is present (`True`), local Windows File History is **not configured** (`False`). Relying on cloud sync alone without a disconnected offline backup means accidental deletion or ransomware encryption can sync across devices.
* **Unverified Router Controls:** While the Wi-Fi link itself uses **WPA2-Personal (CCMP/AES)** rather than unsafe WEP/open Wi-Fi, critical router-level protections (**default admin password, WPS, outdated router firmware, remote management, and guest-network isolation**) cannot be verified from a client laptop alone and must be checked inside the owner's router admin portal.

---

## 2. Prioritized List of Remaining Actions

Complete these safe, reversible steps in order and save redacted screenshots (hiding your Wi-Fi name, passwords, MACs, and public IP) before submitting:

1. **Install Windows Updates Immediately (High Priority)**
   * Open **Settings -> Windows Update -> Check for updates**, install all pending security and cumulative updates, and restart.
   * Capture a screenshot showing *"You're up to date"* with today's timestamp as your **"After" update evidence**.

2. **Verify Windows Security / Antivirus Status (High Priority)**
   * Open **Windows Security -> Virus & threat protection** and confirm real-time protection is **On** and definitions are up to date; run a **Quick Scan** and save a screenshot.

3. **Create an Offline Backup Copy (High Priority)**
   * Confirm OneDrive sync status for important documents, **and** copy critical coursework/personal files onto an external USB drive (or enable File History) that stays unplugged when not backing up.

4. **Review & Harden Own Home Router Settings (Owner Approval / Safe Reversible Order)**
   * Log into your own router's local admin page (record/screenshot **"Before"** settings first; keep a paper note of changes so you do not lock yourself out—factory reset is strictly a last resort with adult/owner approval).
   * Check for and install **router firmware updates**.
   * Confirm **WPS is Disabled** and **Remote/WAN Administration is Disabled**.
   * Replace any default router admin password with a unique 15+ character passphrase stored in your password manager.
   * Check whether **WPA3-Personal** (or WPA2/WPA3 Mixed) is supported without breaking older devices; ensure **Guest Wi-Fi with Client Isolation** is enabled for visitors/IoT.
   * Review the router's **Connected Devices** list to confirm every device belongs to your household, then capture redacted **"After"** screenshots (blurring SSID, passwords, and serial/MAC numbers).

5. **Check Personal Phone & Secondary Devices (Medium Priority)**
   * Verify your smartphone has the latest OS security update, automatic app updates enabled, a strong screen-lock PIN/biometric, and an active encrypted backup.
