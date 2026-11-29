# Contributing

Thanks for helping improve this cheat sheet!

## What to contribute

- Missing ports that are common in labs, CTFs, or real environments
- Corrections to the protocol (`TCP`, `UDP`, or both)
- Clearer, more accurate descriptions
- Fixes to the CLI script or installer

## Format

`PORTS.txt` is the source of truth for the CLI tool. Keep the plain-text layout:

```
PORT/PROTO    service-name    Short description.
                              Continuation line indented to align.
```

- Keep descriptions to one or two short lines.
- Use `TCP`, `UDP`, or `TCP/UDP` for the protocol.
- Indent continuation lines so `ports <search>` still shows useful output.
- If you change `PORTS.txt`, update the matching row in `PORTS.md` too.

## Before opening a pull request

```bash
ports -fullflist | grep -i '<your-port-or-service>'
ports -h
ports <your-port-or-service>
bash -n bin/ports
shellcheck bin/ports install.sh   # if you have shellcheck
```

## Ground rules

- Be accurate; don't guess. If a port is unofficial, say so (e.g. "de facto", "not officially assigned").
- No personal data, credentials, or target IPs.
- Keep it beginner-friendly — explain the acronym at least once.
