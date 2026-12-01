# Residual Risk Across the Twelve Topics

Team Group 4: Shadrack Iga, Yoseph Tesfaye, Tosin Osoba  
CIS 350, Dr. Suboh Alkhushayni  
December 1, 2026

Report 2 calculated loss exposure before this implementation. Those figures stay the starting point: cloud EHR ALE $200,000, legacy firewalls ALE $60,000, endpoints ALE $90,000, and portal ALE $62,500. The work in Reports 2 and 3 lowers likelihood or impact. It does not make residual risk zero.

| Topic | Control now in place | Residual risk that remains |
| --- | --- | --- |
| 1. Security fundamentals and CIA | Unique identities, logs, and tested backups. | A privileged user can still read a record they are allowed to open. |
| 2. Need for security and threat categories | The near-miss path, weak perimeter plus weak offboarding, is documented and assigned. | A new threat category can appear between yearly reviews. |
| 3. Legal, ethical, and professional duties | HIPAA safeguards are mapped to access, logging, and training. eDiscovery has a hold process. | Notification decisions still depend on the facts of a future incident. |
| 4. Risk management | Report 2 ALE figures and treatments drive priority. The EHR remains first. | The lab did not remeasure a new ALE. Residual exposure is lower, not recalculated to a new dollar value. |
| 5. Planning and SecSDLC | Implementation, maintenance, and this recovery plan close the life cycle the first report opened. | A control that is not reviewed on the calendar will decay. |
| 6. Firewalls and network design | UFW default deny. SSH and syslog only from `192.168.160.0/24`. Production design remains NGFW plus VLANs 10, 20, and 30. | A stolen clinic laptop can still use an allowed path if the account and MFA are valid. |
| 7. IDS and IPS | Suricata watches both adapters, alerts on the three OmniHealth rules, and dropped the test ping in IPS mode. | IDS mode, which is the restored state, detects. It does not block until operators turn on the queue. |
| 8. Cryptography | AES-256-GCM is the production choice. The lab demonstrated AES-256-CBC, SHA-256, Ed25519, and TLS 1.3. Passwords use yescrypt. | `www.mnsu.edu` offered only TLS 1.2. A partner with the same limit cannot meet the OmniHealth TLS 1.3 rule until that partner changes. |
| 9. Physical security | Badge plus biometric, locked racks, cameras, and environmental alarms are specified for the data center and clinics. | A tailgating visitor can still reach a public hallway. The rack should not be reachable from that hallway. |
| 10. Implementation | Pilot, ticket, and back-out are required. The lab is the completed pilot. | Later clinics are not automatically protected because one lab pair works. |
| 11. Personnel | Background checks, first-week training, quarterly phishing, and same-day offboarding. | A trained employee can still misuse access. The audit log is the remaining control. |
| 12. Maintenance and recovery | Weekly patches, monthly rule updates, tested restores, hot EHR region, warm clinic, and a legal-hold process. | The hot region can fail with the primary region. The RPO allows 15 minutes of charting to be re-entered. |

The GitHub repository holds the documents, the lab configurations, the screenshots, and the three progress reports so a reviewer can see both the design and the machine that was tested. The slide deck is the spoken version of this same material and is kept by the team for the final presentation.
