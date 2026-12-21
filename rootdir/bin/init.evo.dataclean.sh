#!/vendor/bin/sh
#
# SPDX-FileCopyrightText: The Evolution X Project
# SPDX-License-Identifier: Apache-2.0
#
# Clear vendor HAL state left behind by the 4.14 kernel builds, once.
#

MARKER=/data/vendor/evo_dataclean/kernel-5.4

[ -f "$MARKER" ] && exit 0

for dir in nfc wifi; do
    [ -d "/data/vendor/$dir" ] && find "/data/vendor/$dir" -mindepth 1 ! -type d -delete
done

touch "$MARKER"
