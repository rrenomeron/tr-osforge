#!/usr/bin/bash

# Nextcloud office is only distributed as an RPM/DEB
# The unbranded Euro-Office has a flatpak on Flatpark, however
# it does not seem to be able to save its documents anywhere,
# possibly because it's not using the XDG portals properly.

# This should be temporary until the Flatpak packaging is
# figured out.

curl -L https://download.nextcloud.com/office/desktopeditors/Nextcloud-Office-DesktopEditors-latest-linux-x64.rpm \
    > /tmp/Nextcloud-Office-DesktopEditors-latest-linux-x64.rpm

# Install deps
dnf install -y \
    boost-filesystem \
    dejavu-sans-fonts \
    dejavu-sans-mono-fonts \
    dejavu-serif-fonts \
    libXScrnSaver \
    liberation-narrow-fonts

rpm -i /tmp/Nextcloud-Office-DesktopEditors-latest-linux-x64.rpm

rm /tmp/Nextcloud-Office-DesktopEditors-latest-linux-x64.rpm