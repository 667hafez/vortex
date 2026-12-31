# Build validation reports

No host validation report or binary artifact exists yet.

After external Phase 1 builds, add one report per build host with host and
toolchain versions, exact commands, Windows and Android target results, artifact
paths and hashes, optional installer results, smoke-test results, and a redacted
log location. Do not commit binaries, profiles, credentials, or sensitive logs.

The session storage limit is 1024 MB; validation evidence must remain small.
