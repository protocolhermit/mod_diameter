#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later
#
# mod_diameter - Diameter interface module for FreeSWITCH
# Copyright (C) 2026 Protocol Hermit <protocolhermit@gmail.com>
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 3 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program.  If not, see <https://www.gnu.org/licenses/>.

set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
BASE=/tmp/dm_fs
mkdir -p $BASE/log $BASE/db $BASE/run $BASE/certs
[ -f $BASE/certs/cert.pem ] || "$DIR/gen_certs.sh"
[ -f "$DIR/freeDiameter.conf" ] && cp "$DIR/freeDiameter.conf" $BASE/
exec /usr/local/freeswitch/bin/freeswitch -nc -nonat \
  -conf "${DM_CONF:-$DIR/conf}" -log $BASE/log -db $BASE/db -run $BASE/run
