#!/bin/bash

set -euo pipefail

# Refuse to run if we're already in a container by doing a naive check
SKIP_CONTAINERCHECK=${SKIP_CONTAINERCHECK:-0}
set +u
# shellcheck disable=SC2154
if [[ "${container}x" != "x" && "${SKIP_CONTAINERCHECK}x" == "0x" ]]; then
  echo "Refusing to run because we're already in a container. Override by setting environment variable SKIP_CONTAINERCHECK to 1"
  exit 1
fi
set -u

podman container exists portagetree || podman create -v /var/db/repos/gentoo --name portagetree  gentoo/portage:latest
podman run \
--interactive \
--tty \
--rm \
-v "$(pwd)":/var/db/repos/lisa-k8s \
--volumes-from=portagetree \
gentoo/stage3:latest /var/db/repos/lisa-k8s/update-manifests.sh
