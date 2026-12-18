# Home Network Security Checklist (Before & After Audit)

**Author:** Mounisha P | **Program:** InternCircle Cybersecurity Internship — Week 4 (Project 04)  
**Scope:** Primary Windows 11 Pro laptop (directly inspected via read-only commands on **18 December 2026**) plus own home Wi-Fi router and household devices.  

> **Privacy & Safety Rules Followed:**
> 1. Only inspect a network you own or are authorized to manage—**never touch another person's network**.
> 2. **Record or screenshot current settings before making any change**, and apply one reversible change at a time.
> 3. Keep a **router factory reset strictly as a last resort** (with adult/network-owner approval if locked out).
> 4. **Never publish your Wi-Fi name (SSID), router password, MAC addresses, or public IP address** anywhere in files or screenshots.

---

## 1. Inventory of Own Devices

*All personal identifiers (Wi-Fi SSID, MAC addresses, hostnames, and serial numbers) are intentionally omitted or redacted.*

| Device # | Device Type | Operating System / Role | Connection | Observed / Recorded Baseline Status |
| :-: | :--- | :--- | :--- | :--- |
| **1** | **Primary Laptop** *(Directly Inspected)* | Microsoft Windows 11 Pro (`10.0.22631`, Build `22631`) | Wi-Fi (`802.11n`) | **Verified:** Firewall enabled (`Domain`, `Private`, `Public`); Wi-Fi uses `WPA2-Personal` (`CCMP`/AES); latest hotfix `KB5066133` (`2026-02-27`); OneDrive folder present, File History not configured. |
| **2** | **Home Wi-Fi Router / Gateway** | ISP / Home Router (`[Model Redacted]`) | Main gateway | **Observed via laptop:** Broadcasting `WPA2-Personal / CCMP`. **Owner router admin check pending:** Admin password, WPS toggle, firmware version, remote management, guest Wi-Fi, UPnP. |
| **3** | **Personal Smartphone** | Android / iOS *(Owner device)* | Wi-Fi | **Owner check pending:** OS security patch level, automatic app updates, lock-screen PIN/biometrics, cloud backup enabled. |
| **4** | **Other Household / IoT Devices** *(if present)* | Smart TV / secondary laptop / printer | Main or Guest Wi-Fi | **Owner check pending:** List any connected TVs, tablets, or smart plugs from the router's *Connected Devices* page; move IoT/guest devices to isolated Guest Wi-Fi if supported. |

---

## 2. Observed Evidence (Primary Laptop — 18 December 2026)

![Observed Primary Laptop Security Posture](./screenshots/laptop-baseline-evidence.png)

**Exact Read-Only Findings Observed on Primary Laptop:**
* **Windows Firewall:** `Domain = True`, `Private = True`, `Public = True` (active across all network profiles).
* **Wireless Security Protocol:** `State: connected`, `Radio type: 802.11n`, `Authentication: WPA2-Personal`, `Cipher: CCMP` (AES encryption). *Note: Wi-Fi SSID and BSSID were omitted and never stored.*
* **OS Updates (`Get-HotFix`):** Top 3 recorded hotfixes are `KB5066133` (`2/27/2026`), `KB5068865` (`2/18/2026`), and `KB5068070` (`2/18/2026`) — meaning recorded OS hotfixes are **more than 9 months old** relative to `12/18/2026`.
* **Backup Indicators:** `%USERPROFILE%\OneDrive` exists (`True`), while Windows File History configuration (`Config1.xml`) is absent (`False`).
* **Live Windows Security / Update UI:** Because sandboxed service queries for `WinDefend` and `wuauserv` did not return status details, verify real-time antivirus and pending updates directly in **Settings -> Windows Update** and **Windows Security**.

---

## 3. Router Security Settings Review (Safe, Reversible Guide)

![Home Router Settings Review & Safe Redaction Guide](./screenshots/router-checklist-visual-guide.png)

> **Before changing any setting:** Connect from inside your home network (preferably via Ethernet or with local admin credentials written down safely offline), take a redacted "Before" screenshot of the router page, and change **one setting at a time**.

| Router Control | Risky State ("Before") | Target Safe State ("After") | How to Verify & Redact Evidence |
| :--- | :--- | :--- | :--- |
| **1. Router Admin Password** | Factory default (`admin` / sticker password) | Unique 15+ character passphrase | Confirm password changed; **hide/redact** password field in screenshot. |
| **2. Wi-Fi Encryption Mode** | Open, WEP, WPA, or TKIP | **WPA3-Personal** (or **WPA2-Personal AES/CCMP** minimum) | Observed `WPA2-Personal (CCMP)` on laptop; check router for `WPA3` / `WPA2/WPA3 Mixed`. |
| **3. Wi-Fi Passphrase** | Short, phone number, or ISP default | Unique 3+ random words (15+ chars) | **Never show passphrase or Wi-Fi name (SSID)** in any file or image. |
| **4. WPS (Wi-Fi Protected Setup)** | Enabled (PIN brute-force exposure) | **Disabled (Off)** | Capture screenshot showing `WPS: Disabled`. |
| **5. Router Firmware** | Outdated firmware / manual checks only | Latest vendor firmware + auto-update on (if offered) | Show firmware version & "Up to date"; hide serial number/MAC. |
| **6. Remote / WAN Management** | Enabled from the public internet | **Disabled** (LAN-only administration) | Confirm `Remote Management: Off`; never expose public IP. |
| **7. Guest Wi-Fi Isolation** | Visitors & IoT share main home network | Separate **Guest Network** with **AP/Client Isolation** | Verify guests cannot reach your laptop/printer; blur guest SSID. |
| **8. UPnP (Universal Plug & Play)** | Enabled by default | **Disabled** unless required by a specific trusted device | Record previous state before toggling off so it can be reversed easily. |

---

## 4. Before-and-After Checklist (Tracking Table)

| # | Area | Check Item | "Before" Baseline (Recorded 18 Dec 2026) | "After" Target / Action | Status |
| :-: | :--- | :--- | :--- | :--- | :-: |
| **1** | **Laptop** | Windows Firewall (`Domain/Private/Public`) | `True` on all 3 profiles *(Verified)* | Keep enabled; verify no risky inbound exceptions | **PASS** |
| **2** | **Laptop** | Windows OS & Security Updates | Latest hotfix `KB5066133` dated `2/27/2026` *(Outdated)* | Run **Settings -> Windows Update**, install & reboot; save "You're up to date" screenshot | **ACTION** |
| **3** | **Laptop** | Antivirus / Real-Time Protection | Status not returned in shell query | Open **Windows Security -> Virus & threat protection**, verify green check & run Quick Scan | **ACTION** |
| **4** | **Laptop** | Backups (Cloud + Offline Copy) | OneDrive folder exists (`True`); File History `False` | Confirm OneDrive sync is active AND back up key files to an offline USB drive | **ACTION** |
| **5** | **Router** | Wi-Fi Encryption (`WPA2-AES` / `WPA3`) | `WPA2-Personal / CCMP` observed on laptop | Check router UI for `WPA3-Personal` or `WPA2/WPA3` compatibility; save redacted screenshot | **REVIEW** |
| **6** | **Router** | Admin Password, WPS, Remote Mgmt, Firmware | Not yet verified inside router admin UI | Capture "Before" settings; disable WPS & Remote Admin; update firmware; set strong admin password | **ACTION** |
| **7** | **Router** | Guest Wi-Fi & Device Inventory Audit | Not yet verified inside router admin UI | Review *Connected Devices* list; move guest/IoT devices onto isolated Guest Wi-Fi | **ACTION** |
| **8** | **Phone** | Mobile OS Updates, Lock Screen & Backup | Not yet inspected | Verify latest iOS/Android patches, strong PIN/biometrics, and cloud backup | **ACTION** |

---

*See [`biggest-risk-and-remaining-actions.md`](./biggest-risk-and-remaining-actions.md) for the short note on the biggest risk found and the prioritized remaining actions.*
