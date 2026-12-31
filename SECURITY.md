# Security policy

VORTEX treats Chromium security updates, sandbox integrity, profile privacy,
and extension isolation as release-blocking concerns.

## Reporting a vulnerability

Please **do not open a public issue** for an unresolved vulnerability.

Once the GitHub repository exists, use its **Security → Advisories → New draft
security advisory** private reporting flow. If private vulnerability reporting
has not been enabled, contact the repository owner through the private channel
provided by the owner. The repository setup checklist includes enabling this
flow before publication.

Include:

- The affected VORTEX commit, Chromium revision, and platform.
- A description of the impact and a minimal reproduction where possible.
- Any relevant build flags or extension configuration, with secrets removed.
- Suggested mitigation, if known.

Do not include passwords, authentication tokens, cookies, private keys, or
other sensitive profile data in a report.

## Supported versions

There are no released VORTEX versions yet. The initial engineering baseline is
recorded in `chromium/version/baseline.json`; it is not a claim of a supported
release. Release support and Chromium update policy will be defined before the
public beta.

## Security requirements

- Keep Chromium sandboxing enabled in production builds.
- Use secure HTTPS and certificate-validation defaults.
- Treat renderers and extensions as untrusted or separately permissioned
  components according to Chromium's threat model.
- Validate all data crossing the future Rust C ABI, including lengths, versions,
  null pointers, and enum values.
- Never write secrets to logs or crash reports.
- Keep telemetry off by default; any future diagnostics must be opt-in and
  documented.
- Use least-privilege CI credentials and protect release signing keys.
- Publish checksums and provenance metadata with release artifacts.

## Chromium updates

Select a supported upstream revision, review security and breaking changes,
update the pinned revision, reapply only the required VORTEX patches, and run
compile, browser, extension, and security regression tests before promotion.
See [ARCHITECTURE.md](ARCHITECTURE.md), sections 6 and 11.
