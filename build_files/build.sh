#!/bin/bash

set -ouex pipefail

. /ctx/script.d/10-system.sh
. /ctx/script.d/30-kde.sh
. /ctx/script.d/40-development.sh
. /ctx/script.d/50-artcraft.sh
. /ctx/script.d/60-github-rpm.sh

# if [ "$IMAGE_NAME" == *kde* ]; then
#sh /ctx/30-kde.sh
#fi
#sh /ctx/40-development.sh