# Phishing Email Analysis: Five Sample Emails & Warning-Sign Checklist

**Author:** Mounisha P | **Program:** InternCircle Cybersecurity Internship — Week 3 (Project 03)  
**Safety Protocol Followed:** Links were inspected strictly via safe hover/header inspection without clicking; all URLs are defanged (`hxxps://` and `[.]`); attachments were never opened; all recipient names, phone numbers, and addresses in screenshots are redacted (`[REDACTED]`).

---

## 1. Safe Inspection Method (Before Clicking Anything)

Every email in this analysis was evaluated using a **four-step zero-click inspection**:
1. **Sender & Headers (`From`, `Reply-To`, `Return-Path`, `SPF/DKIM/DMARC`):** Does the domain after `@` match the real organisation, and do authentication checks pass?
2. **Links & Attachments (Hover Only):** Hover over buttons or links to inspect the real destination domain—never click. Treat `.html`, `.zip`, `.exe`, or macro-enabled attachments from unexpected senders as unsafe.
3. **Wording & Social Engineering Tricks:** Watch for artificial panic ("2 hours left"), reward lures ("claim grant"), poor spelling, or generic greetings.
4. **Credential / OTP Rule:** **Real organisations never ask for your password, PIN, or one-time passcode (OTP) by email.**

---

## 2. Summary of the Five Analysed Emails

| # | Scenario | Verdict | Primary Signals Observed |
| :-: | :--- | :---: | :--- |
| **1** | HR Payroll Direct Deposit Suspended | **PHISHING** | Look-alike domain, `Reply-To` mismatch, failed SPF/DMARC, 2-hour panic, password + OTP ask, `.html` attachment |
| **2** | Scheduled Internal IT Maintenance | **GENUINE** | Exact internal domain, matching `Return-Path`, `SPF/DKIM/DMARC: PASS`, calm tone, bookmark-only navigation |
| **3** | Express Courier Unpaid Customs Fee | **PHISHING** | Free webmail sender, suspicious relay `Return-Path`, tiny $2.99 bait asking for card + SMS OTP, look-alike URL |
| **4** | Student Support Grant Claim ($750) | **PHISHING** | Non-`.edu`/unofficial `.org` domain, `.xyz` `Reply-To`, reward lure, spelling errors, asks for SSO password & 2FA |
| **5** | Bank Monthly e-Statement Alert | **GENUINE** | Verified bank subdomain, `SPF/DKIM/DMARC: PASS`, zero login links, explicit anti-OTP reminder |

---

## 3. Detailed Email-by-Email Analysis

### Email 1 — Fake HR Payroll Update & Credential Harvesting (**PHISHING**)

![Annotated Screenshot — Email 1](./screenshots/email-1-phishing-payroll.png)

* **Sender & Header Inspection:**
  * `From`: `HR Payroll Team <alerts@hr-benefits-update[.]com>` — uses a look-alike external domain instead of the employer's real domain.
  * `Reply-To`: `collect-hr-data@external-mailer[.]net` — routes replies to an unrelated third-party domain.
  * `Authentication`: `SPF: FAIL | DKIM: NONE | DMARC: FAIL`.
* **Safe Link & Attachment Inspection:**
  * Hovering over **VERIFY PAYROLL LOGIN NOW** reveals `hxxps://payroll-verify-login[.]example-bad[.]com/auth`.
  * Includes `Payroll_Update_Form.html` — `.html` attachments are frequently used to display offline fake login pages. **Not opened.**
* **Wording & Social Engineering:**
  * Generic greeting (*"Dear Valued Employee"*), urgent deadline (*"within 2 hours or your salary payment will be delayed"*), and an explicit demand for **portal password and OTP**.
* **Verdict & Safe Action:** **PHISHING.** Do not click or open the attachment; report to IT via the official Phish-Report channel and delete.

---

### Email 2 — Legitimate Internal IT Maintenance Notice (**GENUINE**)

![Annotated Screenshot — Email 2](./screenshots/email-2-genuine-it-notice.png)

* **Sender & Header Inspection:**
  * `From` and `Return-Path`: both match `it-notices@interncircle-org[.]example`.
  * `Authentication`: `SPF: PASS | DKIM: PASS | DMARC: PASS`.
* **Safe Link & Attachment Inspection:**
  * **No clickable login links** and **no attachments**. Instructs staff to open the IT Status page via saved company bookmarks.
* **Wording & Social Engineering:**
  * Informational tone, realistic scheduled window (`Sunday 02:00–04:00 UTC`), zero urgency pressure, and explicitly states IT will never ask for passwords, PINs, or OTPs.
* **Verdict & Safe Action:** **GENUINE.** Safe informational notice; verify status independently through saved bookmarks.

---

### Email 3 — Fake Courier Delivery Fee & OTP Scam (**PHISHING**)

![Annotated Screenshot — Email 3](./screenshots/email-3-phishing-delivery-otp.png)

* **Sender & Header Inspection:**
  * `From`: `Express Courier <parcel.alert99@freemail-example[.]net>` — display name claims to be a courier, but the real address is a free webmail account.
  * `Return-Path`: `bounce-promo@cheap-relay[.]biz`; `SPF: SOFTFAIL | DMARC: FAIL`.
* **Safe Link & Attachment Inspection:**
  * Hovering over **PAY $2.99 & ENTER OTP** shows `hxxps://redelivery-fee[.]example-bad[.]com/card-otp` — unrelated to any real courier domain.
* **Wording & Social Engineering:**
  * Uses a tiny `$2.99` fee lure combined with fear (*"returned immediately"* / *"expire permanently"*) to harvest bank card details and a live **SMS OTP**.
* **Verdict & Safe Action:** **PHISHING.** Never pay or enter an OTP; check parcels only by typing the courier's real website or opening its official mobile app.

---

### Email 4 — Spoofed Student Grant & Account Takeover (**PHISHING**)

![Annotated Screenshot — Email 4](./screenshots/email-4-phishing-student-grant.png)

* **Sender & Header Inspection:**
  * `From`: `Student Aid Office <aid@univ-grants-portal[.]org>` — uses a look-alike `.org` domain rather than an official university domain.
  * `Reply-To`: `aid-claims@webform-drop[.]xyz` (untrusted `.xyz` dropbox); `SPF: FAIL | DMARC: NONE`.
* **Safe Link & Attachment Inspection:**
  * Hovering over **CLAIM STUDENT GRANT** reveals `hxxps://univ-grants-portal[.]example-bad[.]com/sso-login`, mimicking a campus Single Sign-On portal.
* **Wording & Social Engineering:**
  * "Too good to be true" `$750` unexpected grant, midnight deadline pressure, spelling/grammar mistakes (*"Congratulation"*, *"unclaim"*, *"recieve"*), and requests the student's **university password and 2FA code**.
* **Verdict & Safe Action:** **PHISHING.** Never click; check official student aid announcements directly inside the university portal and report the message to campus IT.

---

### Email 5 — Legitimate Bank Monthly Statement Alert (**GENUINE**)

![Annotated Screenshot — Email 5](./screenshots/email-5-genuine-bank-statement.png)

* **Sender & Header Inspection:**
  * `From`: `no-reply@alerts.nationalbank[.]example` with matching `Return-Path` (`bounces@alerts.nationalbank[.]example`) and `SPF/DKIM/DMARC: PASS`.
* **Safe Link & Attachment Inspection:**
  * **Link-free notification**—instructs the customer to open the official bank mobile app or type the bank website manually.
* **Wording & Social Engineering:**
  * Neutral tone, no threats or surprise prizes, and reminds customers that the bank **never** asks for passwords, PINs, CVVs, or OTPs by email or unexpected call.
* **Verdict & Safe Action:** **GENUINE.** Safe routine alert; always open your banking app or saved bookmark directly.

---

## 4. Checklist of Phishing Warning Signs

Use this quick checklist whenever an unexpected email arrives:

### A. Sender & Email Headers
- [ ] **Look-alike domain:** Slight misspellings or extra words after `@` (e.g., `hr-benefits-update[.]com` instead of your real company domain).
- [ ] **Free webmail posing as a brand:** Display name says "Courier" or "Support," but the address ends in a free email service.
- [ ] **Mismatched `Reply-To` or `Return-Path`:** Replies route to a completely different external domain.
- [ ] **Failed authentication:** Headers show `SPF: FAIL`, `DKIM: NONE/FAIL`, or `DMARC: FAIL`.

### B. Links & Attachments (Never Click to Check!)
- [ ] **Hover mismatch:** The displayed text says one brand, but the hovered URL points to an unknown domain or strange subdomain.
- [ ] **Risky attachments:** Unexpected `.html`, `.zip`, `.exe`, `.iso`, or macro-enabled `.docm`/`.xlsm` files.
- [ ] **Urgent login buttons:** Pressures you to sign in via an embedded button instead of your normal saved bookmark.

### C. Wording & Social Engineering Tricks
- [ ] **Artificial panic or countdown:** "Account suspended in 2 hours," "final notice," or "forfeit today."
- [ ] **Too-good-to-be-true lures:** Unexpected grants, refunds, prizes, or tiny fees to release a parcel.
- [ ] **Password, PIN, or OTP requests:** **Any email asking for a password, 2FA code, or SMS OTP is a scam.**
- [ ] **Generic greetings & odd phrasing:** "Dear Customer" paired with spelling or grammar errors.

---

*See [`safe-reporting-process.md`](./safe-reporting-process.md) for step-by-step reporting instructions and [`one-page-awareness-guide.md`](./one-page-awareness-guide.md) for the printable staff handout.*
