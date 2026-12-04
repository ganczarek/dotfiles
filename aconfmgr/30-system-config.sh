SetFileProperty / mode 555

CopyFile /etc/default/grub

# Load acpi_call module (e.g. for set_charge_limit.sh)
AddPackage acpi_call # A linux kernel module that enables calls to ACPI methods through /proc/acpi/call
CopyFile /etc/modules-load.d/acpi_call.conf

AddPackage nix # A purely functional package manager
CopyFile /etc/nix/nix.conf
CreateLink /etc/systemd/system/multi-user.target.wants/nix-daemon.service /usr/lib/systemd/system/nix-daemon.service

CopyFile /etc/security/faillock.conf
CopyFile /etc/sysctl.d/99-reisub.conf

# Bluetooth
AddPackage bluetui # TUI for managing bluetooth devices
AddPackage bluez # Daemons for the bluetooth protocol stack
AddPackage bluez-utils # Development and debugging utilities for the bluetooth protocol stack
CopyFile /etc/bluetooth/main.conf
SystemdEnable bluez /usr/lib/systemd/system/bluetooth.service

AddPackage tailscale # A mesh VPN that makes it easy to connect your devices, wherever they are.
CopyFile /etc/default/tailscaled
CopyFile /etc/NetworkManager/conf.d/99-tailscale.conf
CreateLink /etc/systemd/system/multi-user.target.wants/tailscaled.service /usr/lib/systemd/system/tailscaled.service

AddPackage docker # Pack, ship and run any application as a lightweight container
AddPackage docker-buildx # Docker CLI plugin for extended build capabilities with BuildKit
AddPackage docker-compose # Fast, isolated development environments using Docker
CopyFile /etc/firewalld/policies/docker-forwarding.xml
CopyFile /etc/firewalld/zones/docker.xml

# Setup logging with a fingerprint
AddPackage fprintd # D-Bus service to access fingerprint readers
CopyFile /etc/pam.d/lightdm
CopyFile /etc/pam.d/sudo
CopyFile /etc/pam.d/su
CopyFile /etc/pam.d/su-l
CopyFile /etc/pam.d/polkit-1

# AppArmor and Audit
AddPackage apparmor # Mandatory Access Control (MAC) using Linux Security Module (LSM)
AddPackage python-notify2 # Python interface to DBus notifications
AddPackage tk # A windowing toolkit for use with tcl
CopyFile /etc/apparmor/parser.conf
CopyFile /etc/default/grub
CopyFile /etc/tmpfiles.d/audit.conf

# Fonts
AddPackage ttf-hack-nerd # Patched font Hack from nerd fonts library
AddPackage ttf-inconsolata-nerd # Patched font Inconsolata from nerd fonts library
AddPackage ttf-jetbrains-mono-nerd # Patched font JetBrains Mono from nerd fonts library

AddPackage grub-theme-vimix # A blur theme for grub