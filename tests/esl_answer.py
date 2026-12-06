#!/usr/bin/env python3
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

"""Tiny ESL client: answer the first diameter::request that carries a DM-Request-Id.
Usage: esl_answer.py <DIAMETER_RESULT_NAME>. Retries connecting until FreeSWITCH is up."""
import socket, sys, time, urllib.parse

result = sys.argv[1]
deadline = time.time() + 60


def connect():
    while time.time() < deadline:
        try:
            return socket.create_connection(("127.0.0.1", 8021), timeout=2)
        except OSError:
            time.sleep(0.5)
    sys.exit("esl_answer: cannot connect")


def read_frame(f):
    headers = {}
    for line in iter(f.readline, b"\n"):
        if not line:
            return None, ""
        k, _, v = line.decode().partition(":")
        headers[k.strip()] = v.strip()
    n = int(headers.get("Content-Length", 0))
    return headers, (f.read(n).decode() if n else "")


s = connect()
f = s.makefile("rwb")
read_frame(f)                                    # auth/request
f.write(b"auth ClueCon\n\n"); f.flush(); read_frame(f)
f.write(b"event plain CUSTOM diameter::request\n\n"); f.flush(); read_frame(f)
s.settimeout(max(1, deadline - time.time()))
while True:
    h, body = read_frame(f)
    if h is None:
        sys.exit("esl_answer: closed")
    ev = dict((k, urllib.parse.unquote(v.strip())) for k, _, v in (l.partition(":") for l in body.split("\n") if l))
    rid = ev.get("DM-Request-Id")
    if rid:
        f.write(f"api diameter answer id={rid} result={result}\n\n".encode()); f.flush()
        _, reply = read_frame(f)
        print(f"esl_answer: id={rid} -> {reply.strip()}", flush=True)
        break
