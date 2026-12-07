#!/bin/bash

# SUSE Linux VM Cleanup Script
# Run as root on the cloned VM only.

set -e

# 1. Reset machine ID
truncate -s 0 /etc/machine-id
systemd-machine-id-setup

# 2. Reset D-Bus identifier
rm -f /var/lib/dbus/machine-id
dbus-uuidgen --ensure

# 3. Reset SUSE Zypper unique identifier
rm -f /var/lib/zypp/AnonymousUniqueId

# 4. Generate new SSH host keys
rm -f /etc/ssh/ssh_host_*
ssh-keygen -A

# 5. Set new hostname
NEW_HOSTNAME="new-server-name"
hostnamectl set-hostname "$NEW_HOSTNAME"

# 6. Display results
echo ""
echo "SUSE VM cleanup completed."
echo ""
echo "Machine ID:"
cat /etc/machine-id

echo ""
echo "D-Bus Machine ID:"
cat /var/lib/dbus/machine-id

echo ""
echo "Hostname:"
hostname

echo ""
echo "SSH host keys:"
ls -l /etc/ssh/ssh_host_*
