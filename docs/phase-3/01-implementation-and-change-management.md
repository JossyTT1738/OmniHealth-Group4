# Implementation and Change Management

Team Group 4: Shadrack Iga, Yoseph Tesfaye, Tosin Osoba  
CIS 350, Dr. Suboh Alkhushayni  
December 1, 2026

## What this document covers

Topic 10 asks how OmniHealth moves from the Report 2 design to a running control without creating a new outage. The lab already implemented the clinic-network slice: Suricata, UFW, and rsyslog. Production rollout of the cloud EHR, portal, and clinic sites follows the same change path.

## Rollout schedule

| Week | Scope | Success check | Back-out |
| --- | --- | --- | --- |
| 1 | Pilot clinic only. Private network, Sensor, and one workstation image. | Ping, SSH from the clinic subnet, and one forwarded log line. | Restore the previous firewall policy from the change ticket. |
| 2 | Remaining clinics, still monitoring only. Suricata stays in IDS mode. | Alerts appear in the central log. No user-facing block. | Stop the new Sensor service. Traffic already uses `bypass` if the IPS queue is not running. |
| 3 | Default-deny firewall on clinic sensors. SSH and syslog only from the clinic subnet. | Administrators can still sign in. An unapproved port times out and writes a block log. | Re-enable the previous allow rules recorded in the ticket. |
| 4 | IPS drop rules for the approved cases, one rule at a time. | The test ping or test port is dropped and the log names the rule. | Delete the queue and start Suricata in IDS mode, which is what the lab did after the drop test. |
| 5 | Portal and cloud EHR change window. TLS 1.3 and MFA. | A test account completes MFA. A TLS 1.2-only client is refused on OmniHealth services. | Return the load balancer policy to the previous TLS profile. |

The lab schedule is the model for week 1. The Sensor is `omni-sensor-group4` at `192.168.160.2`. The Client is `omni-client-group4` at `192.168.160.3`.

## Who is told, and when

- One week before a clinic change: clinic manager and the on-call clinician, with the maintenance window and a phone number.
- One day before: staff who use the EHR, with a short note that logins may ask for a second factor.
- During the window: the change owner posts start, a checkpoint, and completion in the ticket.
- After the window: a same-day note that says whether the change stayed or was backed out.

No patient message is sent unless the portal itself is unavailable. Legal reviews any notice that would mention a security incident.

## Pilot

The pilot is one clinic and the lab pair of virtual machines. It must show four results before the next clinic is touched:

1. Both adapters have addresses and the machines can ping each other.
2. Suricata loads its configuration and stays running.
3. A default-deny firewall still allows SSH and syslog from the clinic subnet.
4. A client log arrives on the Sensor and lines up in time with an SSH failure.

Those four results were produced in Progress Report 3.

## Change control

Every production change has a ticket with the owner, the reason, the exact commands or config diff, the test, and the back-out. Two people review a firewall or IPS change before it runs. The lab configurations in `configs/` are the baseline. A change that cannot name its back-out does not go forward.

Emergency changes are allowed when patient care is blocked. They still get a ticket within one business day, and the next maintenance review checks them.

## Risk this process reduces

An untracked firewall change can lock clinicians out or open the EHR. The ticket, the pilot, and the tested back-out keep that from becoming the rollout method.
