# VORTEX --- Architecture & Engineering Blueprint

**Status:** Initial architecture baseline (v0.1)\
**Project:** VORTEX\
**Platforms:** Android, Windows, Linux\
**License strategy:** MPL-2.0 for original VORTEX code; Chromium and
third-party components retain their respective licenses.\
**Repository:** To be created later by the implementation agent after
the owner supplies GitHub API access.

> VORTEX is an independent, open-source browser built on a maintained
> Chromium fork, with a Rust application core and platform-specific
> browser integrations. Its product goals are a polished, highly
> customizable interface inspired by the productivity model of Vivaldi,
> and the broadest practical extension compatibility on each supported
> platform.

------------------------------------------------------------------------

## 1. Product vision and non-goals

### 1.1 Vision

Build one coherent browser product for Android, Windows, and Linux. The
platforms should share product behavior, settings formats, core business
logic, and visual language wherever practical, while using
platform-appropriate UI and system integration.

VORTEX is not a new web rendering engine. Chromium remains responsible
for HTML/CSS layout, JavaScript execution, networking primitives,
sandboxing, and the underlying extension framework. Rust is used for
VORTEX-owned application logic where it provides clear value.

### 1.2 Product priorities

1.  Security and timely Chromium security updates.
2.  Reliable page rendering and browser stability.
3.  Extension compatibility, with explicit platform capability
    reporting.
4.  Fast startup, responsive navigation, and low memory overhead.
5.  Excellent tab, bookmark, history, download, and session management.
6.  A coherent, customizable Vivaldi-inspired experience without copying
    Vivaldi's proprietary code or assets.
7.  Reproducible builds and transparent open-source development.

### 1.3 Non-goals for the first release

-   Writing a browser engine from scratch.
-   Promising that every desktop Chrome extension works on Android.
-   Supporting every historical extension API or guaranteeing Manifest
    V2 compatibility.
-   Building a cloud account, sync server, VPN, password manager, or AI
    service before the core browser is stable.
-   Shipping proprietary Google services or assuming that Chrome-branded
    services are available to Chromium builds.
-   Maintaining a private patch set that cannot be rebased and
    security-updated.

------------------------------------------------------------------------

## 2. Architectural decisions

  -----------------------------------------------------------------------
  Area                    Decision                Rationale
  ----------------------- ----------------------- -----------------------
  Rendering engine        Direct Chromium source  Required control over
                          fork                    browser behavior and
                                                  extension integration

  Application logic       Rust workspace          Memory safety and
                                                  shared, testable
                                                  product logic

  Chromium integration    Narrow C ABI / C++      Avoid exposing Chromium
                          bridge                  C++ internals directly
                                                  to Rust

  Android shell           Kotlin + Android UI     Native lifecycle,
                          toolkit                 accessibility, intents,
                                                  downloads, and system
                                                  integration

  Windows/Linux shell     Chromium native         Keeps browser chrome
                          Views/Aura integration  close to the embedded
                          initially               Chromium browser
                                                  process and avoids a
                                                  second webview engine

  Persistence             SQLite, with migrations Portable and
                                                  transactional

  Settings                Versioned TOML or JSON  Human-readable
                          schema; SQLite for      configuration and
                          operational data        robust migrations

  Build                   Chromium GN/Ninja +     Respects each
                          Cargo; Gradle for       ecosystem's native
                          Android packaging       build system

  CI                      GitHub Actions, added   Automated checks and
                          after repository        release artifacts
                          creation                

  License                 MPL-2.0 for original    File-level copyleft
                          VORTEX code             that permits larger
                                                  combined works while
                                                  preserving changes to
                                                  covered files
  -----------------------------------------------------------------------

### Important clarification: what "Rust-powered" means

Chromium is predominantly C++ and will remain so. VORTEX must not
attempt to rewrite Chromium internals in Rust. Rust owns VORTEX-specific
services and domain logic. A small, carefully reviewed bridge connects
those services to Chromium.

The first milestone is not "all browser code in Rust"; it is a working
Chromium fork with a stable, documented Rust integration boundary.

------------------------------------------------------------------------

## 3. High-level system architecture

``` text
                         VORTEX PRODUCT
                               |
              +----------------+----------------+
              |                                 |
       VORTEX APPLICATION                  CHROMIUM FORK
       (shared Rust crates)                (C++ / Java)
              |                                 |
    +---------+----------+             +--------+---------+
    |         |          |             |                  |
  Tabs     Settings   Bookmarks     Content / Blink     V8
  State    & Policy   & History     Network / Storage   JS
    |         |          |             |
 Downloads  Privacy    Sessions     Extension Framework
    |         |          |             |
    +---------+----------+-------------+
              |
        Stable C ABI
              |
      Platform Adapters
        /      |       \
   Android  Windows   Linux
   Kotlin   Chromium  Chromium
   UI       Views     Views
```

### 3.1 Process model

Preserve Chromium's multi-process architecture and sandbox boundaries.
Do not move renderer work, extension execution, or untrusted page
content into the Rust application process.

The Rust core should initially run in the browser process as a library
or a tightly controlled service. It must not become a privileged
general-purpose RPC endpoint for renderer processes.

### 3.2 Trust boundaries

-   Renderer processes are untrusted.
-   Extension processes and service workers are separately permissioned
    and must follow Chromium's security model.
-   Rust services validate all input received across the bridge.
-   IPC messages have explicit schemas, size limits, and error handling.
-   Secrets are never written to logs or crash reports.
-   Browser profile data is treated as sensitive user data.

------------------------------------------------------------------------

## 4. Repository layout

The repository will be created later by an implementation agent after
the owner supplies GitHub API access. The agent must not create it,
publish code, or change account settings before receiving explicit
authorization.

Recommended monorepo layout:

``` text
vortex/
├── ARCHITECTURE.md
├── README.md
├── CONTRIBUTING.md
├── SECURITY.md
├── CODE_OF_CONDUCT.md
├── LICENSE
├── THIRD_PARTY_NOTICES.md
├── rust-toolchain.toml
├── Cargo.toml
│
├── chromium/
│   ├── README.md
│   ├── patches/
│   ├── scripts/
│   └── version/
│
├── rust/
│   ├── Cargo.toml
│   └── crates/
│       ├── vortex-core/
│       ├── vortex-tabs/
│       ├── vortex-settings/
│       ├── vortex-bookmarks/
│       ├── vortex-history/
│       ├── vortex-downloads/
│       ├── vortex-sessions/
│       ├── vortex-privacy/
│       ├── vortex-extension-manager/
│       ├── vortex-storage/
│       ├── vortex-sync/          # later milestone
│       ├── vortex-bridge/
│       └── vortex-test-support/
│
├── bridge/
│   ├── include/
│   ├── cpp/
│   └── docs/
│
├── platforms/
│   ├── android/
│   │   ├── app/
│   │   └── README.md
│   ├── windows/
│   │   └── README.md
│   └── linux/
│       └── README.md
│
├── ui/
│   ├── design-tokens/
│   ├── icons/
│   └── specifications/
│
├── build/
│   ├── chromium/
│   ├── android/
│   ├── desktop/
│   └── packaging/
│
├── tests/
│   ├── integration/
│   ├── extensions/
│   ├── security/
│   └── performance/
│
└── .github/
    ├── workflows/
    ├── ISSUE_TEMPLATE/
    └── PULL_REQUEST_TEMPLATE.md
```

The exact Chromium checkout arrangement may need to change to match
Chromium's recommended `depot_tools` workflow. Do not blindly place the
entire Chromium source tree inside a normal Git subdirectory: Chromium's
source checkout and dependency management are large and have specialized
tooling. The repository may instead track VORTEX patches, scripts,
manifests, and pinned revision metadata while CI checks out Chromium
separately.

------------------------------------------------------------------------

## 5. Rust core design

### 5.1 Crate responsibilities

  -----------------------------------------------------------------------
  Crate                               Responsibility
  ----------------------------------- -----------------------------------
  `vortex-core`                       Application lifecycle, shared
                                      types, orchestration

  `vortex-tabs`                       Tab identifiers, groups/stacks,
                                      ordering, pinned state

  `vortex-settings`                   Typed settings, defaults,
                                      validation, migration

  `vortex-bookmarks`                  Bookmark tree and import/export

  `vortex-history`                    History queries, retention,
                                      deletion

  `vortex-downloads`                  Download metadata and user-facing
                                      policies; Chromium performs actual
                                      downloads

  `vortex-sessions`                   Restore, crash recovery metadata,
                                      window/session state

  `vortex-privacy`                    User-facing privacy settings and
                                      policy coordination

  `vortex-extension-manager`          Extension inventory, enable/disable
                                      UI state, install/update
                                      orchestration

  `vortex-storage`                    SQLite access, schema migrations,
                                      transactions

  `vortex-bridge`                     FFI-safe API and event definitions

  `vortex-sync`                       Future end-to-end encrypted
                                      synchronization
  -----------------------------------------------------------------------

### 5.2 API design

Use opaque identifiers and explicit result types. Do not pass Rust-owned
strings, vectors, trait objects, or complex Rust structs directly
through a C ABI.

Illustrative boundary:

``` c
typedef struct VortexCore VortexCore;

typedef struct {
    uint32_t size;
    uint32_t abi_version;
} VortexBridgeInfo;

int32_t vortex_core_create(
    const VortexBridgeInfo* info,
    VortexCore** out_core
);

int32_t vortex_core_open_profile(
    VortexCore* core,
    const char* profile_path
);

void vortex_core_destroy(VortexCore* core);
```

Rules:

-   Every exported function documents ownership and lifetime.
-   Strings crossing the ABI use documented UTF-8 ownership rules.
-   No Rust panic may unwind across the C ABI.
-   All boundary functions validate null pointers, lengths, versions,
    and enum values.
-   Events use versioned, serializable payloads.
-   Keep the bridge small; do not mirror the entire Chromium API.

### 5.3 Threading

Chromium has strict sequence and thread-affinity rules. The bridge must
marshal calls to the correct Chromium sequence. Rust must not call
sequence-bound Chromium objects from arbitrary threads.

Use asynchronous commands and events for operations that can block.
Never block the UI thread on SQLite, disk I/O, network access, or
extension operations.

------------------------------------------------------------------------

## 6. Chromium fork and maintenance strategy

### 6.1 Source management

-   Use Chromium's official source checkout and `depot_tools`.
-   Pin an exact Chromium revision for every VORTEX development branch.
-   Record the Chromium milestone, commit hash, toolchain requirements,
    and patch series in `chromium/version/`.
-   Keep VORTEX changes as small, reviewable patches wherever practical.
-   Avoid editing generated files or vendored dependencies unless
    Chromium's build requires it.
-   Rebase regularly; security updates are a release blocker, not
    optional maintenance.

### 6.2 Branch model

-   `main`: integration branch for the current supported Chromium
    baseline.
-   `release/<milestone>`: stabilization branches for releases.
-   `feature/<name>`: short-lived feature branches.
-   Security fixes should be backported only when needed and documented.

### 6.3 Chromium update process

1.  Select a supported upstream Chromium revision.
2.  Review upstream security and breaking changes.
3.  Update the pinned revision.
4.  Reapply VORTEX patches.
5.  Resolve API/build changes.
6.  Run compile, browser, extension, and security regression suites.
7.  Produce signed test builds.
8.  Promote only after release checks pass.

Do not advertise a Chromium version as current unless it is verified
against upstream at release time.

### 6.4 Branding and legal separation

VORTEX must use its own name, icons, logos, product strings, and
artwork. Do not reuse Google Chrome or Vivaldi branding. Chromium
trademarks and third-party notices must be respected.

------------------------------------------------------------------------

## 7. Extension architecture --- a critical product requirement

Extension support is a first-class product requirement, not a cosmetic
feature.

### 7.1 Desktop

The Windows and Linux builds should retain Chromium's native extension
framework wherever possible. The product should provide:

-   Extension installation from supported package sources.
-   A clear extension management page.
-   Enable/disable and uninstall controls.
-   Permission review before installation or permission escalation.
-   Extension toolbar actions and overflow handling.
-   Extension options pages and supported context menus.
-   Update checks and rollback-safe installation.
-   Developer mode and unpacked extension loading in development builds.

Chrome Web Store compatibility is a goal, but store access, branding,
account requirements, and distribution rules must be verified. Do not
claim that a VORTEX build is Google Chrome or that Google guarantees
support for it.

### 7.2 Android

Android is the highest-risk extension workstream.

The existence of Chromium's desktop extension framework does not mean
that desktop extensions automatically work in Android Chromium. Android
requires deliberate implementation and testing of extension lifecycle,
UI surfaces, background execution, permissions, tabs, downloads, context
menus, and platform-specific APIs.

Build a capability matrix and expose unsupported APIs clearly. Do not
silently report an extension as fully compatible when key APIs are
missing.

Initial Android extension milestones:

1.  Inventory Chromium extension components and Android limitations at
    the pinned revision.
2.  Define a minimum supported API set.
3.  Load and run a small test extension in a development build.
4.  Implement extension lifecycle and permission UI.
5.  Implement action popup and toolbar integration.
6.  Implement supported tabs, storage, scripting, and content-script
    behavior.
7.  Add extension install/update UX and compatibility tests.
8.  Expand API coverage based on real-world extension tests.

### 7.3 Manifest versions

Support the extension manifest versions and APIs available in the
selected Chromium revision. Do not promise Manifest V2 indefinitely:
Chromium's support policy changes over time. Maintain a published
compatibility table per VORTEX release and platform.

### 7.4 Extension security

-   Show requested permissions before installation.
-   Treat extension packages as untrusted code.
-   Preserve Chromium's extension isolation and process model.
-   Do not bypass permission checks or sandboxing for compatibility.
-   Keep extension update sources and package verification explicit.
-   Provide a way to disable all extensions for troubleshooting.
-   Never inject secrets into extension pages or content scripts.

### 7.5 Extension test suite

Maintain a curated suite containing: - A simple content script. - A
toolbar action and popup. - A service worker/background script. -
Storage API usage. - Tabs and scripting API usage. - Context menu
usage. - An options page. - Permission denial and revocation cases. - An
intentionally unsupported API test.

Test on every platform and publish the exact compatibility results.

------------------------------------------------------------------------

## 8. UI and design system

### 8.1 Recommendation: VORTEX Adaptive Design System

Use a **native-first, shared design language** rather than forcing
identical widgets on all platforms.

-   Android: Kotlin UI using Jetpack Compose, integrated with Chromium's
    Android browser components.
-   Windows/Linux: Chromium Views/Aura for browser chrome in the first
    production architecture.
-   Shared: design tokens, iconography, spacing rules, typography
    guidance, colors, component behavior, and interaction
    specifications.

This avoids introducing a second embedded web engine for the browser
interface and keeps Chromium integration practical. A Rust desktop UI
toolkit may be evaluated later, but it must not compromise Chromium's
windowing, accessibility, input, or extension surfaces.

### 8.2 Visual direction

The visual identity should be modern, restrained, premium, and
customizable:

-   Dark and light themes.
-   Neutral surfaces with one configurable accent color.
-   Clear hierarchy and low visual clutter.
-   Compact and comfortable density modes.
-   Rounded surfaces used consistently, not excessively.
-   Subtle motion; respect reduced-motion settings.
-   High-contrast and accessible states.
-   No copied Vivaldi logos, assets, or proprietary UI code.

### 8.3 Design tokens

Keep tokens platform-independent and versioned:

``` text
color.background
color.surface
color.surface_elevated
color.text_primary
color.text_secondary
color.border
color.accent
color.danger
color.warning
color.success

spacing.1 ... spacing.8
radius.small
radius.medium
radius.large

typography.body
typography.label
typography.title
typography.display

motion.fast
motion.standard
motion.slow
```

Each platform maps these tokens to native UI resources. Token changes
require screenshots and regression review.

### 8.4 Browser layout

Desktop: - Tab bar with pinned tabs and tab groups/stacks. -
Address/search bar with security and permission indicators. -
Customizable toolbar. - Optional side panel for bookmarks, history,
downloads, notes, and reading list. - Split-view capability as a later
milestone. - Status and download surfaces that do not obstruct page
content.

Android: - Adaptive top or bottom toolbar. - Tab switcher with grid/list
options. - Address/search field with clear focus behavior. -
Bottom-sheet menus where appropriate. - One-handed navigation and
gesture support. - Responsive layout for phones, tablets, and foldables.

### 8.5 Accessibility

All controls need keyboard navigation on desktop, screen-reader labels,
visible focus, sufficient contrast, scalable text, and touch targets
appropriate to each platform. Accessibility is part of acceptance
criteria, not a later polish task.

------------------------------------------------------------------------

## 9. Platform integration

### 9.1 Android

-   Kotlin application shell and lifecycle management.
-   Chromium Android browser components / content integration, subject
    to the selected Chromium revision.
-   Rust core compiled for supported Android ABIs through the Android
    NDK.
-   JNI or a carefully defined native bridge between Kotlin and Rust.
-   Android Keystore for future encryption keys.
-   Android DownloadManager integration where appropriate, or
    Chromium-managed downloads with Android notifications.
-   Correct handling of intents, file pickers, permissions, share
    sheets, deep links, and back navigation.
-   Build APKs for local/testing distribution; assess AAB and store
    requirements separately.

ABI targets should be selected from actual device demand and build
capacity. At minimum, evaluate `arm64-v8a`; add other ABIs only when the
release strategy justifies their cost.

### 9.2 Windows

-   Chromium browser process and native Views/Aura integration.
-   Rust core compiled for the supported Windows architecture.
-   Windows installer and portable package as separate release targets.
-   Correct integration with default-browser registration, file
    associations, notifications, downloads, and OS credential facilities
    where appropriate.
-   Code signing for public releases.
-   Installer upgrade, rollback, and uninstall tests.

### 9.3 Linux

-   Chromium browser process and Views/Aura integration.
-   Rust core compiled for supported distributions/architectures.
-   AppImage and/or DEB packaging initially; additional formats only
    when maintainable.
-   Respect XDG directories, desktop entries, MIME handlers,
    notifications, portals, and system theme preferences.
-   Test on a declared set of supported distributions and desktop
    environments.
-   Document codec and proprietary-media limitations where applicable.

### 9.4 Shared behavior

Settings, bookmarks, history models, tab metadata, and import/export
formats should be consistent. Platform-specific capabilities must be
represented explicitly rather than hidden behind misleading parity
claims.

------------------------------------------------------------------------

## 10. Data storage and profile model

Each browser profile has an isolated data directory.

Suggested layout:

``` text
VORTEX/
├── profiles/
│   └── default/
│       ├── chromium-profile/
│       ├── vortex.sqlite
│       ├── settings.json
│       ├── sessions/
│       └── backups/
├── crash-reports/
└── logs/
```

Chromium owns its profile data such as cookies, cache, history
components it manages, extension data, and site storage. VORTEX must not
independently rewrite Chromium's internal databases.

VORTEX-owned data belongs in its own versioned SQLite database. Use
transactions, schema migrations, integrity checks, and
backup-before-migration where appropriate.

Never store passwords, cookies, authentication tokens, or encryption
keys in plaintext VORTEX tables. Prefer Chromium's supported password
and credential facilities where available; do not invent a home-grown
password vault in the initial release.

------------------------------------------------------------------------

## 11. Privacy and security

### 11.1 Baseline requirements

-   Keep Chromium sandboxing enabled in production.
-   Do not add blanket `--no-sandbox` flags to make builds work.
-   Use secure defaults for HTTPS and certificate validation.
-   Provide clear controls for cookies, site permissions, pop-ups,
    notifications, camera, microphone, location, and downloads.
-   Avoid telemetry by default in the initial release.
-   If opt-in diagnostics are added later, document exactly what is
    collected and provide a clear opt-out.
-   Redact sensitive values from logs and crash reports.
-   Keep dependencies minimal and audit Rust crates.
-   Publish a security reporting process in `SECURITY.md`.

### 11.2 Threat model

VORTEX must assume: - Malicious websites may attack renderer and browser
interfaces. - Extensions may be malicious or compromised. - Downloaded
files may be harmful. - Profile data may be exposed if the OS account is
compromised. - Update infrastructure may be attacked. - Build
dependencies and CI credentials may be compromised.

### 11.3 Release security

-   Protect release signing keys.
-   Never store long-lived signing secrets in source control.
-   Use least-privilege CI tokens.
-   Produce checksums and signed release metadata.
-   Keep a documented emergency Chromium security update process.
-   Publish known limitations and supported Chromium baseline.

------------------------------------------------------------------------

## 12. Build and developer workflow

### 12.1 Required toolchains

The exact versions must be pinned per Chromium revision. Expect to use:

-   Chromium `depot_tools`.
-   GN and Ninja as provided/recommended by Chromium.
-   A supported compiler toolchain required by the selected Chromium
    revision.
-   Rust stable, pinned with `rust-toolchain.toml`.
-   Cargo.
-   Android Studio, Android SDK, and Android NDK for Android builds.
-   Visual Studio Build Tools and Windows SDK for Windows builds.
-   Supported Linux build dependencies for Linux builds.

Do not guess toolchain versions. Follow the selected Chromium revision's
official build instructions and record the validated versions in
`docs/build/`.

### 12.2 Build stages

1.  Build unmodified Chromium for one target.
2.  Apply the smallest VORTEX branding/product patch and rebuild.
3.  Build the Rust workspace independently with tests.
4.  Build and test the C ABI bridge.
5.  Link Rust into the Chromium browser process.
6.  Add one end-to-end browser feature.
7.  Repeat on the next platform.

This staged approach isolates Chromium build failures from Rust
integration failures.

### 12.3 Build matrix

  Platform   Initial target   Package
  ---------- ---------------- ------------------------------------
  Android    arm64-v8a        Debug APK, then signed release APK
  Windows    x64              Installer and portable archive
  Linux      x86_64           AppImage and/or DEB

Additional architectures are future scope and must be justified by user
demand and CI capacity.

### 12.4 Reproducibility

Record source revisions, toolchain versions, build flags, and dependency
manifests. CI should build from clean checkouts. Release artifacts
should be traceable to a commit and build workflow.

------------------------------------------------------------------------

## 13. Testing strategy

### 13.1 Test layers

-   Rust unit tests for business logic and data models.
-   Rust integration tests for SQLite and migrations.
-   Bridge ABI tests for ownership, versioning, errors, and thread
    behavior.
-   Chromium browser tests for navigation, profile, permissions, and
    lifecycle.
-   Extension compatibility tests per platform.
-   UI tests for navigation and critical workflows.
-   Security regression tests.
-   Performance tests for startup, tab creation, memory, and scrolling.
-   Upgrade tests from the previous release.

### 13.2 Release acceptance gates

A release must not ship unless:

1.  It is based on a documented Chromium revision with security status
    reviewed.
2.  Core navigation, profile creation, restore, and downloads pass.
3.  No known critical or high-severity VORTEX security issue remains
    unresolved.
4.  Extension compatibility results are published per platform.
5.  Data migrations and upgrade/rollback tests pass.
6.  Installer/package and uninstall flows pass.
7.  No release build disables Chromium sandboxing.
8.  Release artifacts have checksums and provenance metadata.

### 13.3 Performance budgets

Set numerical budgets only after collecting baseline measurements on
representative devices. Track startup time, memory per tab, idle memory,
scrolling smoothness, battery impact on Android, and binary size. Avoid
inventing targets before a working baseline exists.

------------------------------------------------------------------------

## 14. Development roadmap

### Phase 0 --- Project foundation

-   Confirm name: VORTEX.
-   Create public repository after owner supplies GitHub API access.
-   Add license, contribution, security, and third-party notice files.
-   Add architecture and build documentation.
-   Establish issue labels, branch protection, and CI permissions.

**Exit condition:** repository and development process are usable; no
browser feature is claimed yet.

### Phase 1 --- Chromium proof of build

-   Pin a Chromium revision.
-   Build an unmodified Chromium target on one developer machine.
-   Produce a local Android build and one desktop build.
-   Document exact build steps and hardware/storage requirements.

**Exit condition:** reproducible local builds for at least one desktop
target and Android.

### Phase 2 --- Minimal VORTEX shell

-   Apply VORTEX product branding.
-   Add a minimal native browser interface.
-   Implement navigation, tabs, address bar, profile, and settings entry
    point.
-   Preserve Chromium's security model.

**Exit condition:** a branded browser can browse normal websites
reliably.

### Phase 3 --- Rust integration

-   Create Rust workspace and pinned toolchain.
-   Implement the stable C ABI.
-   Integrate settings and tab metadata.
-   Add Rust tests and bridge tests.

**Exit condition:** a real browser feature is owned by Rust and works
through the bridge on a target platform.

### Phase 4 --- Core browser features

-   Bookmarks, history, downloads, sessions, import/export.
-   Search engine configuration.
-   Theme tokens and customization.
-   Crash recovery and profile handling.

**Exit condition:** daily-browsing essentials work and survive
restart/upgrade.

### Phase 5 --- Extension support

-   Desktop extension management and compatibility suite.
-   Android extension feasibility prototype, then staged API
    implementation.
-   Permission UX and compatibility matrix.
-   Store/package installation policy and update design.

**Exit condition:** supported extension APIs are tested and documented
on each platform.

### Phase 6 --- VORTEX design system and productivity features

-   Complete Android and desktop visual systems.
-   Tab groups/stacks, side panel, reading list, notes, split view.
-   Accessibility and UI regression testing.

**Exit condition:** consistent, polished product experience on all
supported platforms.

### Phase 7 --- Release engineering

-   Signed packages, checksums, release notes, update mechanism.
-   Security response process.
-   Supported platform matrix and upgrade policy.
-   Public beta, feedback, and stable release.

**Exit condition:** maintainable public releases with a sustainable
Chromium update cadence.

### Phase 8 --- Optional future capabilities

-   End-to-end encrypted sync.
-   Additional Linux package formats.
-   More Android extension APIs.
-   Advanced content blocking.
-   Additional profiles and workspace features.

These features must not delay security updates or the first stable
browser.

------------------------------------------------------------------------

## 15. GitHub and automation instructions

The GitHub repository will be created later by the implementation agent
after the owner provides API access.

When authorized, the agent should:

1.  Confirm the intended GitHub account or organization and repository
    visibility.
2.  Create `vortex` as a public repository unless the owner explicitly
    chooses otherwise.
3.  Upload the reviewed initial project documentation and scaffolding.
4.  Add MPL-2.0 license and third-party licensing notices.
5.  Configure branch protection and least-privilege GitHub Actions
    permissions.
6.  Never publish API tokens, signing keys, passwords, or personal
    credentials.
7.  Use a fine-grained token with only the permissions required for
    repository creation and initial setup.
8.  Ask before enabling paid services, creating cloud infrastructure, or
    granting broad organization permissions.

The owner should provide credentials only through the agent's approved
secure authorization mechanism. Never paste a personal access token into
a source file, commit, issue, prompt log, or public chat.

------------------------------------------------------------------------

## 16. Licensing

### 16.1 VORTEX license

Use **Mozilla Public License 2.0 (MPL-2.0)** for original VORTEX source
files.

Why: - It is open source and widely recognized. - Modifications to
MPL-covered files must remain available under MPL when distributed. - It
allows VORTEX to be combined with components under other compatible
terms, subject to those components' licenses. - It is less restrictive
for a multi-component browser than applying a strong copyleft license to
the entire combined product.

### 16.2 Chromium and third-party code

Do not assume the entire browser is covered by MPL-2.0. Chromium and
every bundled dependency retain their own licenses and notices. Maintain
a third-party inventory and include required license texts and
attribution in source and binary distributions.

Before the first public binary release, review the complete dependency
and trademark obligations. This document is an engineering plan, not
legal advice.

------------------------------------------------------------------------

## 17. Open questions to resolve during implementation

These are deliberate engineering decisions, not blockers to documenting
the project:

-   Exact Chromium revision and supported release cadence.
-   Whether Windows and Linux will share one desktop build configuration
    or need platform-specific patches.
-   Exact Android Chromium integration path for the chosen revision.
-   Which extension APIs can be supported on Android without
    destabilizing Chromium.
-   Whether the first Linux release is AppImage, DEB, or both.
-   Whether VORTEX will provide automatic updates on each platform or
    rely initially on manual releases/package repositories.
-   Whether optional telemetry will ever be introduced.
-   Which languages will be supported in the initial UI.

Resolve each item with a short architecture decision record (ADR) under
`docs/adr/`.

------------------------------------------------------------------------

## 18. Definition of success

VORTEX is successful when it is a maintainable, security-updated
Chromium browser with:

-   Reliable Android, Windows, and Linux builds.
-   A genuinely shared Rust application core.
-   Native, accessible platform interfaces.
-   Strong and transparently documented extension compatibility.
-   Vivaldi-inspired productivity and customization features implemented
    independently.
-   Public source, reproducible build instructions, clear licensing, and
    a sustainable release process.

**The first engineering objective is intentionally small:** build a
clean Chromium baseline, then integrate one Rust-owned feature through a
minimal stable bridge. Do not begin by implementing every Vivaldi
feature at once.
