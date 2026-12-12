# Password Policy Audit: Evaluating a Legacy Policy Against Modern NIST & NCSC Guidance

**Author:** Mounisha P | **Program:** InternCircle Cybersecurity Internship — Week 2 (Project 02)  
**Benchmark Standards:** NIST SP 800-63B-4 (July 2025), UK NCSC Password Guidance, CISA *Secure Our World*

> **Safety Note:** Never type or paste a real password into any third-party "password strength checker" or unknown website during an audit or daily work. Only evaluate policies conceptually or through trusted local/built-in password manager tools.

---

## 1. Sample Legacy Policy Under Audit

To evaluate common real-world mistakes, this audit examines a typical legacy small-business / campus-style policy (**"Legacy IT Policy v1.4"**):

1. Passwords must be **at least 8 characters** long and **no longer than 20 characters**.
2. Every password **must contain at least 1 uppercase letter, 1 lowercase letter, 1 number, and 1 special symbol** (`!@#$%`). Spaces are not allowed.
3. All staff must **change their password every 90 days** and cannot reuse the last 3 passwords.
4. **Copy-paste and browser autofill are disabled** on the login page to "prevent unauthorized copying."
5. Accounts use **password-only login** (Two-Step Verification is optional and disabled by default).
6. Forgotten passwords are reset using **two security questions** (e.g., *"What was your first pet's name?"* or *"What city were you born in?"*).
7. Any password meeting the character rules above is accepted; there is **no check against known leaked or common passwords**.

---

## 2. Side-by-Side Comparison with NIST SP 800-63B-4 & NCSC Guidance

| Policy Area | Legacy Policy v1.4 | Modern Guidance (NIST SP 800-63B-4 & NCSC) | Audit Verdict |
| :--- | :--- | :--- | :--- |
| **Minimum Length** | 8 characters for password-only login | **15+ characters** when password is the only factor; **8+ characters** when paired with MFA (CISA recommends 16+ or 3 random words). | **Fail** (too short for single-factor) |
| **Maximum Length & Characters** | Capped at 20 characters; spaces banned | Must allow **at least 64 characters** and accept **all printable ASCII (including spaces) and Unicode** characters. | **Fail** (blocks passphrases) |
| **Complexity / Composition** | Must mix upper, lower, digit, and symbol | **Must NOT impose arbitrary composition rules.** Length and unpredictability beat forced symbol formulas. | **Fail** (causes predictable patterns) |
| **Forced Expiration** | Mandatory reset every 90 days | **Prohibited** on a calendar schedule. Change passwords **only when there is evidence of compromise**. | **Fail** (weakens passwords over time) |
| **Breach / Blocklist Checks** | None | **Mandatory screening** against leaked/breached passwords, common dictionary words, and context terms (like company/user name). | **Fail** (allows breached passwords) |
| **Password Managers & Paste** | Copy-paste and autofill disabled | **Must allow paste and autofill** so staff can safely use password managers instead of memorizing weak logins. | **Fail** (blocks safe behavior) |
| **Two-Step Verification (MFA)** | Optional / off by default | **Required on all key accounts**, preferring phishing-resistant MFA (passkeys/FIDO2) or authenticator apps over SMS. | **Fail** (single point of failure) |
| **Account Recovery** | Guessable personal trivia questions | **Must NOT rely on pre-selected knowledge-based trivia**; use verified recovery channels (email/MFA reset codes). | **Fail** (easily guessed via social media) |

---

## 3. Weak Rules Identified and Why They Backfire

### Weak Rule 1: Mandatory 90-Day Password Changes
* **Why it backfires:** When people are forced to invent a brand-new password four times a year across multiple systems, they take mental shortcuts. They increment a number or season (`Summer2025!` -> `Autumn2025!` -> `Winter2026!`) or write the changing password on a sticky note on their monitor. Automated attackers can guess incremental updates easily, while the organization wastes time on helpdesk lockouts—without stopping a thief who already stole an account today.
* **Modern fix:** Remove calendar resets. Require a change **only** when a breach, phishing click, or suspicious login occurs.

### Weak Rule 2: Forced Character Complexity (Upper + Lower + Number + Symbol)
* **Why it backfires:** Humans respond to arbitrary rules in remarkably predictable ways: capitalize the first letter, swap `a` for `@` or `o` for `0`, and put `1!` at the end (e.g., `Welcome1!` or `P@ssw0rd!`). Password-cracking tools test those exact substitutions first. Meanwhile, a longer 3-word passphrase with no symbols is mathematically much harder to crack and far easier to type accurately.
* **Modern fix:** Drop composition rules completely; rely on **length** (15+ characters or 3+ random words) and **blocklist checks**.

### Weak Rule 3: Short 8-Character Limit & 20-Character Cap (No Spaces)
* **Why it backfires:** On a password-only account, an 8-character password is far below NIST SP 800-63B-4's **15-character minimum**. At the same time, capping length at 20 characters and banning spaces prevents users from typing natural multi-word passphrases (like `coffee lamp river clouds`, 24 characters) or letting a password manager generate 24–32 character random strings.
* **Modern fix:** Require 15+ characters (or 8+ with MFA), allow spaces and Unicode, and support at least 64 characters.

### Weak Rule 4: Blocking Copy-Paste and Autofill
* **Why it backfires:** Disabling paste was meant to stop carelessness, but it makes password managers unusable. If staff cannot paste from a password vault, they fall back to short, memorable passwords and reuse them across multiple websites—making credential-stuffing attacks far more likely.
* **Modern fix:** Explicitly enable copy-paste and autofill so using a password manager is effortless.

### Weak Rule 5: No Check Against Breached or Common Passwords
* **Why it backfires:** A password like `January2026!` satisfies every legacy complexity rule (12 characters, upper, lower, digits, symbol), yet variations of months, seasons, and company names sit in every public breach dictionary. Without automated screening, the system invites already-compromised passwords.
* **Modern fix:** Check new passwords at creation/change against known breached-password lists, dictionary words, and the organization's own name/username.

### Weak Rule 6: Optional / Missing Two-Step Verification (2SV / MFA)
* **Why it backfires:** Even a strong password can be lost to a phishing page or infostealer malware on a personal device (the Verizon 2025 DBIR found 46% of corporate logins in infostealer logs came from unmanaged personal devices). Without a second verification step, a single stolen password gives an attacker immediate entry.
* **Modern fix:** Make Two-Step Verification mandatory on email, cloud storage, finance, and remote access—preferring passkeys or authenticator apps.

### Weak Rule 7: Personal Security Questions ("First Pet" / "Birth City")
* **Why it backfires:** Personal trivia is rarely secret—birthdays, hometowns, schools, and pet names are routinely shared on social media or exposed in public records. That allows attackers to bypass the password completely through the "Forgot Password" flow.
* **Modern fix:** Replace knowledge-based trivia questions with verified recovery codes, secondary authenticated devices, or IT-verified resets.

---

## 4. Non-Technical Readability & Usability Evaluation

Before rolling out the replacement policy (see [`modern-password-policy.md`](./modern-password-policy.md) and [`staff-one-page-guide.md`](./staff-one-page-guide.md)), the rewritten rules were tested against four plain-language usability criteria:

1. **Zero-jargon test:** Technical terms like *"entropy," "algorithmic composition,"* and *"verifier blocklist"* are replaced with everyday phrases like *"length," "three random words,"* and *"blocked leaked passwords."*
2. **Actionable in 60 seconds:** A non-technical staff member can create a compliant login immediately using either the built-in password manager or three unrelated words—without counting uppercase letters or symbols.
3. **Why before What:** Every rule states *why* it protects the employee (so rules feel helpful rather than bureaucratic).
4. **Safe behaviour is the easiest path:** Allowing copy-paste, recommending a password manager, and ending 90-day resets eliminate the biggest daily frustrations that previously drove risky shortcuts.
