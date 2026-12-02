#!/bin/bash

# 1. Reset machine ID
truncate -s 0 /etc/machine-id
systemd-machine-id-setup

# 2. Reset D-Bus identifier
rm -f /var/lib/dbus/machine-id
dbus-uuidgen --ensure

# 3. Generate new SSH host keys
rm -f /etc/ssh/ssh_host_*
ssh-keygen -A

# 4. Set new hostname
hostnamectl set-hostname new-server-name

echo "Debian VM cleanup completed."
echo "Machine ID:"
cat /etc/machine-id

echo "Hostname:"
hostname
