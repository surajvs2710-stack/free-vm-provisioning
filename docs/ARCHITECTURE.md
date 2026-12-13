# Architecture

Each script is standalone and follows the same shape:

1. **Inputs from the environment** with example defaults; account-specific
   values (region/zone) have no default and must be supplied.
2. **Dry-run gate:** print the plan and exit unless an explicit
   confirmation variable is set, so reading or accidentally running a
   script creates and bills nothing.
3. **One provider action** using the provider's own CLI (`az`, `gcloud`)
   or `apt-get` on the instance — authentication is the operator's,
   completed outside these scripts.
4. **Exit guidance:** print how to check cost status and how to delete
   what was created.

## Deliberate non-goals

- No sign-up, login, credential handling, or renewal automation.
- No registry/state of accounts or machines, and no inventory of any
  real deployment.
- No promise that an example size/region is free; offers change and the
  provider's documentation is the only authority.
- No mesh/network enrolment: optional tooling may be *installed*, but
  joining any network is a separate manual step by the owner.
