# Contributing

Thanks for helping improve mod_diameter.

## Getting set up

```bash
make test                         # unit tests; needs only a C compiler and make
tests/peer/setup_venv.sh          # one-time: Python venv for the test HSS/OCS peer
make install && tests/run_integration.sh   # needs FreeSWITCH + freeDiameter; installs the module first
```

The integration sandbox loads the *installed* module, so always `make install` before running it.

## Guidelines

- Keep pure helpers (for example `src/dm_num.h`) free of FreeSWITCH/freeDiameter calls so they stay
  unit-testable.
- Treat Diameter messages and configuration values as untrusted input: validate lengths and numeric
  conversions and never silently truncate.
- Add a test with each change, including a negative test for anything that parses input.
- Keep the build warning-free (`-Wall -Wextra` where the Makefile sets it).
- Update `README.md`, `docs/` and `CHANGELOG.md` when behavior changes.
- One logical change per commit, with a conventional prefix (`feat:`, `fix:`, `docs:`, `test:`, `refactor:`, `build:`).
- New files carry the SPDX/GPL header used in `src/`. Contributions are accepted under GPL-3.0-or-later.

## Reporting bugs

Open an issue with the FreeSWITCH and freeDiameter versions, your `diameter.conf` (with secrets removed),
and the relevant log lines. For vulnerabilities see [SECURITY.md](SECURITY.md).
