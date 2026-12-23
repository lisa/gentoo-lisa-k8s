#!/bin/bash

set -euo pipefail

if [[ ! -d /var/db/repos/gentoo ]]; then
  echo "Can't find /var/db/repos/gentoo. Is this even Gentoo?? Need a container? Use run-container.sh to run this script instead"
  exit 1
fi

if [[ ! -d /var/db/repos/gentoo/eclass ]]; then
  echo "missing the eclasses, so let's grab them"
  emerge-webrsync
fi

cd /var/db/repos/lisa-k8s

find "$(pwd)" -maxdepth 3 -mindepth 3 -name "*.ebuild" -exec ebuild {} manifest \;
