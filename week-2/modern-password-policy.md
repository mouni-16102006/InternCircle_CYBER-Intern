# Modern Password & Account Protection Policy

**Organization:** Sample Small Business / Student Team (Replacement for Legacy Policy v1.4)  
**Aligned With:** NIST SP 800-63B-4 (July 2025), UK NCSC Guidance, CISA *Secure Our World*  
**Review Cycle:** Annual (or following major guidance updates)

---

## Purpose & Core Principle

Passwords exist to keep our accounts, customer trust, and work files safe—not to slow people down. Old rules that demanded random symbols and 90-day resets made passwords harder to remember and easier for attackers to guess. **This policy makes the safest choice the easiest choice** by explaining *why* every rule exists.

---

## Policy Rules (What to Do and Why)

### 1. Make Passwords Long—Not Complicated
* **The Rule:**
  * Accounts **with Two-Step Verification (MFA)** must have a password of at least **12 characters** (technical floor: 8 characters minimum per NIST SP 800-63B-4).
  * Any account **without Two-Step Verification** must use a passphrase of at least **15 characters**.
  * All systems must allow **up to at least 64 characters**, including **spaces** and special/Unicode characters, and must **not** force uppercase letters, numbers, or symbols.
* **Why This Exists:** Length protects far better against automated guessing than tricky symbol substitutions like `P@ssw0rd1!`. Allowing spaces lets you use **three or more random words** (for example, `mango bicycle thunder`—note: never use sample examples as your real password) that are easy to remember and hard to crack.

### 2. Use a Unique Password for Every Account (Via a Password Manager)
* **The Rule:** Never reuse a work password on personal websites (or vice versa). Use the approved **password manager** to generate and store a unique, random password (16+ characters) for each site. Systems **must allow copy-paste and autofill**.
* **Why This Exists:** If a third-party shopping or forum site suffers a data breach, criminals automatically try those leaked email-and-password pairs on work email and banking portals. A password manager means you only need to memorize one strong passphrase, while every account gets its own lock.

### 3. Turn On Two-Step Verification (2SV / MFA) Everywhere
* **The Rule:** Two-Step Verification is **mandatory** for work email, cloud storage, financial tools, admin dashboards, and remote access. Use **passkeys / hardware keys** or an **authenticator app** (with number matching where available) rather than SMS text messages whenever supported.
* **Why This Exists:** Passwords alone can still be tricked out of someone on a fake login page or copied by malware. A second step (a tap on your phone or fingerprint passkey) stops an attacker even if they somehow get your password.

### 4. No Calendar Password Resets—Change Only When Compromised
* **The Rule:** We do **not** require changing passwords every 30, 60, or 90 days. Change a password immediately **only if**:
  * You receive a breach alert or suspect someone else saw or learned your password,
  * You accidentally entered it on a suspicious link, or
  * IT notifies you of an account compromise.
* **Why This Exists:** Forced calendar resets push people into predictable patterns (`Spring2026!`, `Summer2026!`) and sticky notes. Keeping a strong, unique password—and replacing it fast when trouble happens—is both safer and less stressful.

### 5. Block Common and Leaked Passwords Automatically
* **The Rule:** Our login systems automatically check new passwords against known breached-password lists, common dictionary words, keyboard patterns (`qwerty`, `123456`), and words tied to our organization or your username.
* **Why This Exists:** Even a 15-character password is unsafe if it appears in a public list of leaked passwords or matches the company name. Automated checks catch unsafe choices at setup without adding complexity rules.

### 6. Keep Recovery Safe & Never Test Real Passwords Online
* **The Rule:**
  * Do **not** use personal trivia ("first pet," "mother's maiden name," "birth city") for password recovery; use verified recovery codes or IT-confirmed identity checks.
  * **Never enter a real work or personal password into any external "password strength checker" website.**
* **Why This Exists:** Answers to personal trivia are often easy to find on social media, and untrusted "password checker" websites could record what you type.

---

## Quick Compliance Summary for System Administrators

| Control | Standard Required |
| :--- | :--- |
| Minimum password length | 15+ chars (single-factor) / 8+ chars minimum with MFA (12–16 recommended) |
| Maximum length & characters | At least 64 characters; all printable ASCII (including spaces) & Unicode allowed |
| Composition rules | **None** (do not force uppercase/digit/symbol quotas) |
| Copy-paste & password managers | **Enabled** on all login and password-change fields |
| Periodic expiration | **Disabled** (reset only upon suspected/confirmed compromise) |
| Compromised password screening | **Enabled** against public breach corpora & context words |
| Two-Step Verification (2SV/MFA) | **Mandatory** for email, cloud, admin, finance, and remote logins |

---

## What Happens If Something Goes Wrong?
If you think you reused a password, clicked a phishing link, or noticed an unexpected login prompt, **report it to IT immediately**. Reporting early helps us reset the account safely—there is **no blame** for reporting a mistake quickly.
