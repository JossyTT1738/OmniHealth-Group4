# OmniHealth — CIS 350 final repository

Team Group 4: Shadrack Iga, Yoseph Tesfaye, Tosin Osoba  
Course: CIS 350, Information Security  
Instructor: Dr. Suboh Alkhushayni  
Final files due: December 3, 2026

## What the final milestone asked for

The milestone asks for a complete project repository with code and scripts, personnel training, maintenance plans, and disaster-recovery documentation that addresses residual risk across all 12 topics.

| Requirement | Where it is |
| --- | --- |
| Progress Report 1 | `docs/progress-reports/Progress-Report-1.docx` |
| Progress Report 2 | `docs/progress-reports/Progress-Report-2.docx` |
| Progress Report 3, with screenshots | `docs/progress-reports/Progress-Report-3.docx` |
| Lab screenshots | `evidence/screenshots/` |
| Suricata rules and settings | `configs/sensor/` |
| UFW policy | `configs/sensor/ufw-rules.txt` |
| rsyslog server and client | `configs/sensor/10-remote.conf`, `configs/client/90-forward.conf` |
| Status script | `scripts/show-lab-status.sh` |
| Implementation and change management | `docs/phase-3/01-implementation-and-change-management.md` |
| Personnel security and training | `docs/phase-3/02-personnel-security-and-training.md` |
| Maintenance, monitoring, and eDiscovery | `docs/phase-3/03-maintenance-monitoring-and-ediscovery.md` |
| Disaster recovery and business continuity | `docs/phase-3/04-disaster-recovery-and-business-continuity.md` |
| Residual risk across 12 topics | `docs/phase-3/05-residual-risk-across-12-topics.md` |
| Final 22-slide presentation | `Final-Presentation/OmniHealth-Final-Presentation.pptx` |

## Lab addresses

UTM assigned these addresses. They replace the guide's `10.10.10.0/24` everywhere in the lab.

| Machine | Hostname | Private | Internet |
| --- | --- | --- | --- |
| Sensor | omni-sensor-group4 | 192.168.160.2 | 192.168.64.2 |
| Client | omni-client-group4 | 192.168.160.3 | 192.168.64.3 |

Suricata is left in IDS mode. The IPS drop rule is in `local.rules` and is active only while the queue is running. The firewall allows TCP 22 and UDP 514 only from `192.168.160.0/24`.
