# Windows PC platform

Phase 1 targets an unmodified Windows x64 `chrome` build, producing
`out/Windows/chrome.exe` on a suitable Windows machine. The build runbook is in
`../../docs/build/phase-1-windows-android.md`.

A Windows installer `.exe` is a separate packaging artifact. Chromium's
`mini_installer` target can be evaluated after the program build is validated;
no installer has been produced yet.

Windows builds require the Visual Studio, Windows SDK, compiler, and other
versions specified by the pinned Chromium instructions. Do not guess them or
claim a Windows build before it has been produced and tested.
