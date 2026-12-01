#!/usr/bin/bash

set -eoux pipefail
source /ctx/oci/tr-osforge/build/helpers/utils.sh

$DNF_CMD install -y \
    cloud-init \
    patch \
    pcsc-utils \
    nethogs