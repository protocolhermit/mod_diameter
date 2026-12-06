# Security policy

## Reporting a vulnerability

Please do not open a public issue for security problems. Use GitHub's private
**Security advisories** ("Report a vulnerability") on this repository and include the FreeSWITCH and
freeDiameter versions, a description or capture of the Diameter message that triggers the problem, and
the impact you expect.

## Scope and deployment advice

mod_diameter parses Diameter messages from peers and maps their AVPs to channel variables that dialplans
and other modules may act on. Treat peers as semi-trusted:

- secure the Diameter transport (TLS/IPsec or a trusted network) and restrict which peers can connect;
- do not use values received from a peer in shell commands or unvalidated dialplan expansions;
- keep TLS keys and `freeDiameter.conf` readable only by the FreeSWITCH user.

## Supported versions

Fixes are made on the default branch.
