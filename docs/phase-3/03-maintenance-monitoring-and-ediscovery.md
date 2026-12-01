# Maintenance, Monitoring, and eDiscovery

Team Group 4: Shadrack Iga, Yoseph Tesfaye, Tosin Osoba  
CIS 350, Dr. Suboh Alkhushayni  
December 1, 2026

## What this document covers

Topic 12 keeps the controls from Reports 1 through 3 working after the project week ends, and it tells the team how to preserve evidence when Legal asks for it.

## Patch and review calendar

| When | Work | Owner |
| --- | --- | --- |
| Weekly | Apply security updates on the Sensor and clinic workstations in the maintenance window. Confirm Suricata is still active afterward. | Network administrator |
| Weekly | Read the failed-login summary and the UFW block sample. Open a ticket for a source that repeats. | Security lead |
| Monthly | Rerun the Suricata rule update. Confirm the three OmniHealth local rules are still present. | Security lead |
| Monthly | Vulnerability scan of the clinic subnet from an approved scanner. Clinic systems only. | Network administrator |
| Quarterly | Restore one backup and confirm a sample record opens. Review accounts that have not signed in for 90 days. | Operations and HR |
| Quarterly | Phishing exercise from the personnel plan. | Security lead |
| Yearly | Full risk review using the Report 2 register. Update residual risk if a control changed. | Team lead |

A failed weekly update is retried inside two days. It is not skipped until the next month.

## What is watched

The Sensor already collects two views of the same event.

- Suricata `fast.log` for the OmniHealth ICMP, SSH, patient-records, and IPS drop rules.
- `/var/log/remote/` for the Client's forwarded syslog, including the clinic user's report of repeated failed logins.
- The SSH journal for `Failed password` lines.
- UFW logs for `UFW BLOCK` on ports that are not 22/tcp or 514/udp from `192.168.160.0/24`.

An incident ticket is opened when any two of those sources describe the same source address inside the same hour. That is the correlation the lab demonstrated with `wronguser` from `192.168.160.3`.

## Vulnerability work

Scans run from inside the clinic network or from the approved scanner, against OmniHealth addresses only. Findings are rated, assigned, and given a due date. A critical finding on an internet-facing portal system is patched or isolated within 72 hours. An internal clinic finding follows the weekly window unless it is being exploited.

## eDiscovery

A legal hold starts only from a written request by Legal. The security lead does not decide the scope alone.

1. Legal names the people, the date range, and the systems.
2. The security lead writes that scope into the ticket and stops deletion for those mailboxes, home folders, EHR audit exports, and Sensor logs.
3. Copies are made with the original timestamps kept. The working copy is not the only copy.
4. The copy is stored where the case team can read it and the rest of the staff cannot.
5. A chain-of-custody line records who copied the evidence, when, from which host, and who received it.
6. When Legal releases the hold, deletion returns to the normal retention schedule. Nothing is deleted early to make the case "cleaner."

Sensor logs used as evidence include the identity of the host and the time. Screenshots are supporting context. The log file is the record.

## Retention

| Record | Kept |
| --- | --- |
| EHR audit and security logs | 6 years, unless a hold is longer |
| Firewall and Suricata alerts | 1 year online, then archived for the remainder of the 6-year security-log period |
| Personnel training completion | Length of employment plus 6 years |
| Backup catalogs | 90 days of daily points, plus 12 monthly points |

These periods match a healthcare record that may be requested long after the visit. They are the project standard for OmniHealth, not a claim about a specific state statute beyond HIPAA's documentation expectations.
