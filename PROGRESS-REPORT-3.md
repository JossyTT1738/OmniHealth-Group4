# OmniHealth Progress Report 3

**Course:** CIS 350, Information Security  
**Instructor:** Dr. Suboh Alkhushayni  
**Team Group 4:** Shadrack Iga, Yoseph Tesfaye, Tosin Osoba  
**Date:** December 1, 2026  
**Lab host:** Yoseph Tesfaye's Mac, Apple M4, UTM 5.0.9, Debian 13.8.0 arm64

## Introduction

Progress Report 3 implements the Phase 2 controls designed in Reports 1 and 2. Two Debian virtual machines on UTM now share a private clinic network. The Sensor watches that network, blocks selected traffic, enforces a default-deny firewall, and collects the Client's logs. The cryptographic tests use made-up patient data only.

UTM Host Only does not use the guide's manual addresses `10.10.10.1` and `10.10.10.20`. The Mac assigned `192.168.160.0/24`, so every rule that the guide wrote for `10.10.10.0/24` uses `192.168.160.0/24`. The Sensor is `192.168.160.2`. The Client is `192.168.160.3`.

## Lab architecture

| Role | Hostname | CPU / RAM / disk | Shared (internet) | Host Only (clinic) |
| --- | --- | --- | --- | --- |
| Sensor | omni-sensor-group4 | 2 / 4096 MB / 25 GB | enp0s1 192.168.64.2/24 | enp0s2 192.168.160.2/24 |
| Client | omni-client-group4 | 1 / 2048 MB / 20 GB | enp0s1 192.168.64.3/24 | enp0s2 192.168.160.3/24 |

The Mac gateway on the shared network is `192.168.64.1`. The Mac gateway on the private network is `192.168.160.1`. Both machines answered ping in both directions, and both reached `deb.debian.org`. The Client hostname was corrected from `omniv-client-group4` to `omni-client-group4`, including `127.0.1.1` in `/etc/hosts`.

Both machines were fully upgraded. The installed tools are curl, jq, nmap, tcpdump, net-tools, vim, spice-vdagent, and qemu-guest-agent. Suricata, UFW, and rsyslog were added on the Sensor. rsyslog was added on the Client.

## Intrusion detection and prevention

Suricata 7.0.10 runs on the Sensor and watches `enp0s1` and `enp0s2`. `HOME_NET` is `192.168.160.0/24`. The rules file is `/var/lib/suricata/rules/suricata.rules` plus `/etc/suricata/rules/local.rules`. `suricata -T` ended with "Configuration provided was successfully loaded." The service is enabled and reported `active (running)`, with the log line "Engine started" for both adapters.

Three local rules alerted during the test:

- `OMNIHEALTH ICMP ping to protected network` (sid 1000001), three times, from `192.168.160.3` to `192.168.160.2`.
- `OMNIHEALTH SSH connection attempt` (sid 1000002), from the Client to port 22.
- `OMNIHEALTH access to patient-records path` (sid 1000003), when the Client requested `/patient-records`.

`testmynids.org` no longer returns the old `uid=0(root)` page. It now returns a domain-parking page, so the Emerging Threats known-bad response did not appear. The three local rules are the IDS evidence.

IPS mode queued input on `enp0s2` to Suricata, with `bypass` so traffic still flows if Suricata stops. A drop rule (sid 1000010) then blocked ICMP from the clinic network. The Client's `ping -c 4 192.168.160.2` lost all four packets. `fast.log` recorded four `[Drop] OMNIHEALTH IPS blocked ping from clinic network` lines. The queue was deleted and the Suricata service was started again. The next ping succeeded, 0% loss, which confirms the return to IDS mode.

## Firewall

UFW on the Sensor is active at startup. Incoming traffic is denied. Outgoing traffic is allowed. The two permanent allows are:

1. TCP 22 from `192.168.160.0/24`, SSH from the clinic network only.
2. UDP 514 from `192.168.160.0/24`, syslog from the clinic network only.

SSH from the Mac at `192.168.160.1` still worked after the firewall was enabled. A temporary web page on port 8080 was not allowed. The Client's `curl` timed out, and the Sensor journal recorded `[UFW BLOCK]` from `192.168.160.3` to port 8080. A temporary allow for that one address and port made the page load. That rule was then deleted. The numbered status again shows only rules 1 and 2.

These rules match the Report 2 design: default deny, administration only from the clinic network, and a path for central logs.

## Central logging

rsyslog Option A is the SIEM for this report. The Sensor listens on UDP 514 and writes one file per sender under `/var/log/remote/`. `rsyslogd -N1` ended with "End of config validation run." The Client forwards every message to `192.168.160.2:514`.

The Client message `OMNIHEALTH test event from clinic workstation` arrived in `/var/log/remote/omni-client-group4.log` at 00:59:57. The incident scenario then produced three matching views of the same event:

- Sensor SSH journal, 01:00:15 through 01:00:24: three `Failed password for invalid user wronguser` lines from `192.168.160.3`.
- Suricata, the same seconds: three `OMNIHEALTH SSH connection attempt` alerts from `192.168.160.3` to port 22.
- Client log on the Sensor, 01:00:24: `OMNIHEALTH clinic user reports repeated failed logins to sensor`.

## Cryptographic architecture

Production OmniHealth traffic and records use AES-256-GCM at rest, TLS 1.3 in transit, and IPsec for site-to-site clinic links. Passwords stay as a salted slow hash. Signatures use Ed25519. Keys are generated on the system that owns them, stored separately from the ciphertext, rotated on a schedule, and retired rather than reused.

The live demo used made-up data: "Patient: Test Patient, MRN 000123, Diagnosis: sample only."

- AES-256-CBC with PBKDF2 and 600,000 iterations encrypted the file. The ciphertext begins with the OpenSSL `Salted__` header and is not the original text. Decryption matched the original byte for byte. OpenSSL's `enc` command cannot produce AES-256-GCM, so the demo is CBC only. The production plan remains AES-256-GCM because GCM detects tampering.
- SHA-256 of the original and the decrypted file was `eec7c8ce72b1a28684b52a0cffb83d39b654734783e88fbba4780f6061ad69ba`. After "Diagnosis changed" was appended, the edited file hashed to `b371601a4a9e4291e98c025e371c036436738da55c19ec50efd244912b0d5419`.
- The account hash prefix is `$y$j9T$nDql.R19kZOUs`. The `$y$` prefix is yescrypt: salted and slow. The rest of the hash is not shown.
- An Ed25519 signature over the original record verified. After one added byte, verification failed.
- `www.mnsu.edu:443` negotiated TLS 1.2, cipher `ECDHE-RSA-CHACHA20-POLY1305`. It did not complete a TLS 1.3 handshake. `deb.debian.org:443` negotiated TLS 1.3, cipher `TLS_AES_128_GCM_SHA256`. The architecture still requires TLS 1.3 for OmniHealth services. A partner site that offers only TLS 1.2 would be limited to that version or replaced.

## Physical security blueprint

The primary data center and each remote clinic use the same control set, scaled to the room.

- Access: badge plus biometric confirmation at the data-center door and at each clinic server closet. Visitors sign a log and wear a badge that expires the same day. Tailgating is challenged by the person who opened the door.
- Racks: locked cabinets, separate keys from the room badge, and no shared clinic-staff access to the sensor and log server.
- CCTV: cameras face each entrance, the rack row, and the loading door. Recording is retained with the same log-retention period as the SIEM. Cameras do not point at screens that display patient records.
- Environment: temperature and moisture alarms, a raised leak sensor in the data center, and an orderly shutdown if cooling fails.
- Tamper response: a opened rack or a forced door creates a log event and a call to the on-call administrator. Removable media is not left in clinic workstations.

These controls reduce theft of hardware that holds electronic protected health information and reduce an unlogged visitor reaching the Sensor.

## Testing and troubleshooting

The Client installer first had no package mirror selected. Choosing the United States mirror `deb.debian.org` let the install finish. After login, `enp0s1` was up with no IPv4 address on both machines. A DHCP profile named `shared` on `enp0s1` restored internet access. The private network was left on the addresses the Mac assigned.

`www.mnsu.edu` does not offer TLS 1.3, which is why the forced TLS 1.3 command produced alert 70. The TLS 1.3 proof was repeated against `deb.debian.org`. `testmynids.org` has changed owners and no longer serves the classic test payload.

## Screenshot checklist

Each screenshot must be a full Mac screen, with the menu-bar clock visible, and a terminal showing:

`echo "OmniHealth lab – Team Group 4 – Yoseph Tesfaye – $(hostnamectl hostname) – $(date)"`

The captures still to take are both `ip -br address` outputs, the successful ping, `suricata -T` and `systemctl status suricata`, `fast.log` with the OMNIHEALTH alerts, the failed IPS ping beside the `[Drop]` line, `ufw status verbose numbered` beside a `[UFW BLOCK]` line, the remote client log and the failed-login lines, and the encrypt, hash, and signature results.

## Conclusion

The Sensor now detects clinic pings, SSH attempts, and requests for a patient-records path, and it can drop the ping when placed in IPS mode. The firewall allows SSH and syslog only from `192.168.160.0/24`. The Client's logs, including the failed-login report, arrive on the Sensor and line up in time with the SSH journal and the Suricata alerts. The cryptographic tests support AES-256 at rest, a yescrypt password hash, Ed25519 signatures, and TLS 1.3 in transit.

## References

Alkhushayni, S. (2026, November 12). *CIS 350 project: Virtual machine setup and troubleshooting guide*.

Debian Project. (2026). *Debian 13 (trixie)*. https://www.debian.org/

Open Information Security Foundation. (2026). *Suricata user guide*. https://suricata.io/documentation/
