# AGENTS.md

Three standalone bash examples; no shared library, no state files.

- Never add account identifiers, hostnames, IPs, keys, tokens, regions or
  zones tied to a real account, or any registry of someone's machines.
  Inputs are environment variables; examples use `<...>` placeholders.
- Keep the dry-run-by-default confirmation gate in every script.
- Do not state provider free-tier terms as facts; point at provider docs.
- Verify with `bash -n` on every script and a dry-run of each.
