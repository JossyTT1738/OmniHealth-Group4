# Personnel Security and Training

Team Group 4: Shadrack Iga, Yoseph Tesfaye, Tosin Osoba  
CIS 350, Dr. Suboh Alkhushayni  
December 1, 2026

## What this document covers

Topic 11 addresses the human path into OmniHealth. Report 1 identified weak vetting and slow offboarding as a way an old account keeps access to electronic protected health information. The controls below apply to employees, contractors, and clinic staff who can reach the EHR, the portal, or the Sensor.

## Before access is granted

| Check | Employee with EHR access | Contractor | Clinic staff, clinical apps only |
| --- | --- | --- | --- |
| Identity and work eligibility | Required | Required | Required |
| Criminal-history check allowed by role and state law | Required | Required | Required for staff who view records |
| Sanction and exclusion check | Required | Required | Required |
| Signed acceptable-use and confidentiality agreement | Required | Required | Required |
| Manager and HR approval in the ticket | Required | Required | Required |

Access is not turned on until the ticket lists the role, the systems, and the end date for contractors. Privileged access to the Sensor, firewall, or log server needs a second approver from the security lead.

## First week

1. Account created with a unique identity. No shared clinic logins.
2. MFA enrolled before the first EHR or portal session.
3. Twenty-minute awareness module: what a patient record is, how to report a suspicious message, and why a password is not sent in chat or email.
4. Role module for clinicians: minimum necessary access, and how to print or export a record only through the approved path.
5. Technical module for administrators: the clinic subnet is the only path for SSH and syslog, and a failed login is investigated rather than ignored.

Completion is recorded by HR. An account whose training is unfinished after seven days loses EHR access until the module is done.

## Phishing exercise

Once each quarter, the security lead sends a simulated message to staff. The message asks for a password, a badge photo, or an urgent record download. It does not use a real patient name.

- A person who reports the message is recorded as a pass.
- A person who enters credentials sees an immediate teaching page, then a ten-minute follow-up module within five days.
- Results are reported as counts by clinic, not as a public list of names.
- A repeat click within the same quarter triggers manager coaching, not an automatic firing.

The exercise tests the human path that the firewall cannot see.

## Offboarding

The manager submits the termination or contract-end ticket before the last hour of access when the departure is planned.

1. Disable the account and MFA tokens the same day.
2. Retrieve the badge, laptop, and any token.
3. Remove the account from EHR, portal, VPN, and the Sensor administrator group.
4. Keep the mailbox and home folder for the retention period. Do not delete them on the last day if Legal has not released them.
5. Confirm, in the ticket, that SSH keys and clinic VPN profiles were revoked.

A same-day departure uses the same list, started by HR as soon as the decision is final. The next business day, a second person checks that the account cannot sign in.

## Why this matters for residual risk

Background checks and offboarding reduce the chance that an unapproved person keeps a valid login. They do not remove the risk of a current employee misusing access. That residual risk is handled by unique identities, MFA, minimum necessary roles, and the audit log.
