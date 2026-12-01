# Disaster Recovery and Business Continuity

Team Group 4: Shadrack Iga, Yoseph Tesfaye, Tosin Osoba  
CIS 350, Dr. Suboh Alkhushayni  
December 1, 2026

## What this document covers

Topic 12 also asks how OmniHealth continues care when a site, a link, or the cloud EHR is unavailable. Report 2 treated the cloud EHR as the highest annual loss exposure. This plan is the operational response to that residual risk.

## Recovery targets

| System | RTO | RPO | Why |
| --- | --- | --- | --- |
| Cloud EHR | 4 hours | 15 minutes | Clinicians need the record during the same shift. |
| Patient portal | 8 hours | 1 hour | Portal delay is serious and is not the same as losing the clinical record. |
| Clinic Sensor and logs | 24 hours | 24 hours | Detection can pause. Care should not. |
| Clinic workstation image | Next business day | Last good image | A spare imaged device is the workaround. |

RTO is the time to restore the service. RPO is the largest amount of data the organization accepts losing.

## Backups

- Cloud EHR: vendor snapshots plus an OmniHealth export to a second region every 15 minutes. A quarterly restore test opens one non-production record.
- Portal: nightly application backup and a tested redeploy from the last known-good build.
- Sensor: weekly copy of `/etc/suricata`, `/etc/ufw`, `/etc/rsyslog.d`, and the remote log directory. The copies in this repository's `configs/` folder are the lab baseline, not the only backup.
- Workstations: a current gold image. Staff do not keep the only copy of a record on the laptop.

Backups are encrypted with AES-256-GCM. The backup key is held by operations and a second person, not stored on the same disk as the backup.

## Sites

| Type | OmniHealth use |
| --- | --- |
| Hot | Second cloud region for the EHR, already receiving replicas. Failover is a DNS and access-control change, then a clinician test login. |
| Warm | A second clinic can take walk-in patients with the EHR if the first clinic building is closed. Network equipment is racked but not carrying that clinic's daily load. |
| Cold | A contracted space with power and cooling, used only if both a clinic and the warm site are unavailable. Equipment is not left powered there. Bringing it up takes days, so it is not the EHR plan. |

The lab virtual machines are the design model. They are not the hot site.

## Emergency workflow

1. The person who sees the outage calls the on-call administrator and opens the incident ticket.
2. The administrator decides, within 30 minutes, whether this is a local clinic fault, a link fault, or an EHR fault.
3. If the EHR is unavailable and the hot region is healthy, operations starts failover and tells clinic managers when the test login succeeds.
4. If a clinic building is unusable, patients are directed to the named warm clinic. Paper downtime forms are used only until the EHR session is back, and they are entered the same day.
5. If the event is also a security incident, the security lead preserves logs before rebuilding a host. Rebuild does not erase the only copy of the log.
6. After service returns, the ticket records the start time, the restore time, what data was re-entered, and what will change before the next event.

## Communication

Clinicians hear from their clinic manager. Patients hear from the portal status page or the clinic front desk, and only that the system is temporarily unavailable. Breach notification, if the facts require it, is a Legal decision after the event is understood. Staff are not asked to invent a cause in the waiting room.

## Residual risk this plan accepts

A hot region can fail at the same time as the primary region. The 15-minute RPO means a short period of charting can be lost and must be re-entered. A cold site will not keep a clinic open the same afternoon. Those limits are accepted because the alternative is an unread record with no tested restore.
