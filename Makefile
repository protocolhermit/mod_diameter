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

PKG_CONFIG_PATH := /usr/local/freeswitch/lib/pkgconfig
PKGCONF := PKG_CONFIG_PATH=$(PKG_CONFIG_PATH) pkg-config
FS_CFLAGS := $(shell $(PKGCONF) --cflags freeswitch)
MODDIR := $(shell $(PKGCONF) --variable=modulesdir freeswitch)
CFLAGS += -fPIC -g -O2 -Wall $(FS_CFLAGS)
LDLIBS := -lfdcore -lfdproto -lpthread
LIBTOOL := libtool --quiet --tag=CC
SRCS := $(wildcard src/*.c)
HDRS := $(wildcard src/*.h)
OBJS := $(SRCS:.c=.lo)

mod_diameter.la: $(OBJS)
	$(LIBTOOL) --mode=link $(CC) $(CFLAGS) -o $@ $(OBJS) $(LDLIBS) -rpath $(MODDIR) -module -avoid-version -shared

src/%.lo: src/%.c $(HDRS)
	$(LIBTOOL) --mode=compile $(CC) $(CFLAGS) -c $< -o $@

install: mod_diameter.la
	$(LIBTOOL) --mode=install install -c mod_diameter.la $(MODDIR)/

clean:
	$(LIBTOOL) --mode=clean rm -f mod_diameter.la $(OBJS)

test:
	$(CC) -Wall -Wextra -o tests/test_num tests/test_num.c && tests/test_num

.PHONY: install clean test
