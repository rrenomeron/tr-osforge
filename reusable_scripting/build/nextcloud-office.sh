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

# Hackery to allow the RPM to install files in /opt
mkdir -p /usr/lib/opt/nextcloud-office
ln -s /usr/lib/opt/nextcloud-office /var/opt/nextcloud-office
cat > /usr/lib/tmpfiles.d/999-nextcloud-office-in-opt.conf << EOF
L+?  "/var/opt/nextcloud-office"  -  -  -  -  /usr/lib/opt/nextcloud-office
EOF

dnf install -y nextcloud-office-nextcloudoffice

rm /etc/yum.repos.d/nextcloud-office.repo
