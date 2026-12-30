#!/bin/bash

set -ouex pipefail

# https://github.com/R-Dson/bazzite-based-cosmic-nvidia/

dnf5 -y copr enable ryanabx/cosmic-epoch
dnf5 -y copr enable lizardbyte/stable
dnf5 group install -y cosmic-desktop
dnf5 install -y Sunshine
setcap cap_sys_admin+p /usr/bin/sunshine

dnf5 -y upgrade --refresh

dnf5 clean all && \
rm -rf /var/cache/dnf/*

### Enable services
systemctl disable display-manager && systemctl enable cosmic-greeter.service -f
systemctl enable podman.socket
systemctl --global enable sunshine.service
