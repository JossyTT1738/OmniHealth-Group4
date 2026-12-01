# OmniHealth Progress Report 3 checklist

Team for Reports 2 and 3: Shadrack Iga, Yoseph Tesfaye, Tosin Osoba.
Kundai Mark is an author of Progress Report 1 only.
Screenshot identity: Yoseph Tesfaye, Team Group 4.
Laptop: Apple M4, 16 GB RAM, macOS 26.6.2.

## Completed

- Reviewed Progress Report 1, Progress Report 2, the project scope, and the Virtual Machine Setup & Troubleshooting Guide.
- Inspected the Mac with read-only commands.
- Copied the four source documents into this folder.
- Downloaded Debian 13.8.0 arm64 netinst and verified SHA-256 `f4e05f67b5c74e3ff7b24c2a8f889960f9eb31fe0c1ac8513d27d5656958b6b3`.
- Installed UTM 5.0.9 from the official release.
- Confirmed 45.69 GB free, then created the local Sensor VM `omni-sensor-group4`.
- Verified with `utmctl list` that UTM registered the Sensor VM and that `utmctl start` reported it started.

Sensor settings that were written and listed by UTM:

- Apple virtualization, aarch64, local only.
- 2 CPUs, 4096 MB RAM, 25 GB sparse disk (allocated space was 16 KB before installation).
- Debian 13.8.0 arm64 netinst attached for the installer.
- Adapter 1: Shared Network, for internet.
- Adapter 2: Host Only, the private network between the two VMs.
- UTM does not use the guide's 10.10.10.1 address. After Debian is installed, the real Host Only addresses from `ip -br address` will be used.

## In progress

- Client hostname is now `omni-client-group4`. `/etc/hosts` has `127.0.1.1 omni-client-group4`.
- Client `enp0s2` is `192.168.160.3/24`. Client `enp0s1` received DHCP `192.168.64.3/24`.
- Sensor `enp0s2` is `192.168.160.2/24`. Sensor `enp0s1` received DHCP `192.168.64.2/24`.
- Each VM can ping the other on `192.168.160.0/24`, the Mac gateway `192.168.64.1`, and `deb.debian.org`.
- The Mac SSH key is installed for `yoseph` on both VMs. Hosts are `omni-sensor` and `omni-client`.

## Completed this session, after the Sensor install

- Sensor Debian installation finished and the installed system booted to Xfce. Yoseph logged in as `yoseph`.
- Yoseph verified inside the Sensor VM: hostname `omni-sensor-group4`, Debian 13 ARM64, address `192.168.160.2`, SSH active and enabled, and membership in the sudo group.
- From the Mac, `ping -c 2 192.168.160.2` received both replies. The address is on UTM bridge `bridge101` (`192.168.160.1`).
- Both VMs are fully upgraded. Installed packages: curl, jq, nmap, tcpdump, net-tools, vim, spice-vdagent, and qemu-guest-agent.
- Suricata 7.0.10 is enabled and running on the Sensor, watching `enp0s1` and `enp0s2`. `HOME_NET` is `192.168.160.0/24`. The config test said the configuration loaded. A ping from the Client produced three `OMNIHEALTH ICMP ping to protected network` alerts. A connection to port 22 produced `OMNIHEALTH SSH connection attempt`. A request for `/patient-records` produced `OMNIHEALTH access to patient-records path`.
- IPS mode dropped the Client ping: 4 packets sent, 0 received. `fast.log` recorded `[Drop] OMNIHEALTH IPS blocked ping from clinic network`. The queue was removed and Suricata was returned to IDS mode. The same ping then succeeded again.
- UFW on the Sensor is active: default deny incoming, allow outgoing, SSH 22/tcp and syslog 514/udp only from `192.168.160.0/24`. A test page on port 8080 timed out, the journal showed `[UFW BLOCK]`, the temporary allow let the page load, and that rule was deleted.
- rsyslog on the Sensor listens on UDP 514 and writes `/var/log/remote/omni-client-group4.log`. The Client forwarded `OMNIHEALTH test event from clinic workstation` and `OMNIHEALTH clinic user reports repeated failed logins to sensor`. Three failed logins for `wronguser` from `192.168.160.3` at 01:00:15–01:00:24 match three Suricata SSH alerts.
- OpenSSL on the Client: AES-256-CBC decrypt matched the sample record; the SHA-256 hash changed after the record was edited; an Ed25519 signature verified and then failed after one byte changed. The password hash prefix is `$y$`, so it is yescrypt. `www.mnsu.edu` negotiated TLS 1.2 only. `deb.debian.org` negotiated TLS 1.3, cipher `TLS_AES_128_GCM_SHA256`. `testmynids.org` no longer returns the old `uid=0(root)` page.

## Pending

- Full-screen Mac screenshots are in `evidence/screenshots/`. The Word file is `OmniHealth-Progress-Report-3.docx`.

## Failed

- None.

## Not verified yet

- The Word report includes the full-screen captures. `testmynids.org` did not return the old known-bad page. `www.mnsu.edu` negotiated TLS 1.2; TLS 1.3 was confirmed with `deb.debian.org`.
