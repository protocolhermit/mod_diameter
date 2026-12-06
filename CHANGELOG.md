# Changelog

All notable changes to this project are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [0.1.0] - 2026-12-06

First tagged release.

### Added
- Diameter client/server for FreeSWITCH embedding [freeDiameter](https://www.freediameter.net/): send
  Sh UDR, Ro CCR, Rf ACR and other requests from dialplan (`diameter_request`) and the ESL API.
- Declarative AVP mapping to and from channel variables (`diameter.conf`), including grouped and
  repeated AVPs.
- Handling of inbound requests (e.g. Sh PNR) with a configurable answer, and ESL events for them.
- `diameter` API command, request/answer result variables and timeouts.
- Python test HSS/OCS peer and an integration suite (`tests/run_integration.sh`), valgrind leak gate,
  and numeric-conversion unit tests (`make test`).
- GPL-3.0-or-later `LICENSE`, SPDX headers, contributing and security documents.
