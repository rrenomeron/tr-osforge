#!/usr/bin/bash

# Nextcloud office is only distributed as an RPM/DEB
# The unbranded Euro-Office has a flatpak on Flatpark, however
# it does not seem to be able to save its documents anywhere,
# possibly because it's not using the XDG portals properly.

# This should be temporary until the Flatpak packaging is
# figured out.
set -eou

tee /etc/yum.repos.d/nextcloud-office.repo > /dev/null << 'EOF'
[nextcloud-office]
name=Nextcloud Office
baseurl=https://download.nextcloud.com/office/repo/rpm/stable/$basearch
enabled=1
gpgcheck=1
repo_gpgcheck=1
gpgkey=https://download.nextcloud.com/office/repo/nextcloud-office.asc
EOF


dnf install -y nextcloud-office-nextcloudoffice

rm /etc/yum.repos.d/nextcloud-office.repo
