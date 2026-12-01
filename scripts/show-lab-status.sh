#!/bin/sh
# Read-only status for the OmniHealth lab. Run from the Mac after both VMs are up.
# No passwords are stored in this script.
set -e
echo "=== Sensor ==="
ssh -o BatchMode=yes omni-sensor 'hostname; ip -br address; systemctl is-active suricata; systemctl is-enabled suricata'
echo "=== Client ==="
ssh -o BatchMode=yes omni-client 'hostname; ip -br address'
echo "=== Private-network ping from the Client ==="
ssh -o BatchMode=yes omni-client 'ping -c 2 -W 2 192.168.160.2'
