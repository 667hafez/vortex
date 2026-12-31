# Contributing to VORTEX

Thank you for contributing to VORTEX. The project is in its foundation stage;
please read the architecture before proposing implementation work.

## Ground rules

- Read [ARCHITECTURE.md](ARCHITECTURE.md) and the relevant ADR under
  `docs/adr/` before changing the design.
- Keep Chromium's process model, sandbox boundaries, and extension security
  model intact. Do not add `--no-sandbox` to make a build work.
- Do not vendor the Chromium source tree or generated dependencies into this
  repository. Track VORTEX patches, scripts, and pinned revision metadata instead.
- Use VORTEX branding and assets; do not copy Chrome or Vivaldi proprietary
  code, logos, or artwork.
- Original VORTEX source files are licensed under MPL-2.0. Third-party code
  keeps its own license and notices.
- Never commit credentials, API tokens, signing keys, profile data, passwords,
  cookies, or private crash data.

## Branch model

- `main`: integration branch for the current supported Chromium baseline.
- `release/<milestone>`: stabilization branches for releases.
- `feature/<name>`: short-lived feature branches.

Security fixes should be backported only when needed and documented. A Chromium
security update is a release blocker, not an optional maintenance task.

## Making a change

1. Discuss substantial design changes in an issue and, when needed, an ADR.
2. Create a focused feature branch from `main`.
3. Keep changes small and reviewable. Do not mix unrelated Chromium rolls,
   branding, and feature work.
4. Add or update tests appropriate to the change:
   - Rust unit and integration tests for VORTEX-owned logic.
   - Bridge ABI tests when the C ABI changes.
   - Chromium browser tests for browser behavior.
   - Platform and extension tests when those areas change.
5. Update documentation and third-party notices when dependencies or build
   inputs change.
6. Open a pull request with a clear description, test evidence, and any known
   limitations.

## Current phase constraints

Phases 0 and 1 are limited to project foundation and proving unmodified
Chromium builds. Phase 2 introduces the VORTEX shell; Phase 3 introduces the
Rust workspace and C ABI. Please do not jump ahead without an architecture
decision and a clear reason.

## Reporting problems

Use the issue templates for bugs and feature requests. For a suspected
vulnerability, follow [SECURITY.md](SECURITY.md) instead of opening a public
issue.

## Code of conduct

All participation is governed by [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).
