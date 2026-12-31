# Build scripts

No host-specific build helper is enabled in this session.

The previous Linux-oriented helper has been removed because the owner directed
the current product scope to Windows PC and Android and specified a 1024 MB
session storage limit. The host-specific commands are documented in
`../../docs/build/phase-1-windows-android.md`.

After external validation, add small Windows PowerShell and Android Bash helpers
that verify the pinned commit and a clean checkout, build only the requested
target, and record artifact hashes. Do not add a helper that downloads Chromium
or SDK dependencies into this session workspace.
