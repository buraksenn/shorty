# Contributing to Shorty

## Requirements

- macOS 13+
- Swift 6 / Xcode command line tools

## Build and Install

`./build-app.sh --install` builds and installs **Shorty Dev** as `/Applications/Shorty Dev.app` (set `SHORTY_INSTALL_DIR` to install elsewhere). Shorty Dev is your local build next to the release:

- Its own bundle ID (`dev.shorty.Shorty.dev`), so macOS keeps a separate Accessibility approval for it and switching between Dev and the release never asks again.
- An orange icon, and a circled D on the menu bar cup, so the two are not mistaken for each other.
- The same config and clipboard history as the release. Only one runs at a time: `--install` and `install.sh` quit whichever is running, and Dev's menu has `Switch to Shorty` to go back to the release.
- It does not turn on Launch at Login, so the Mac always starts the release.

`./build-app.sh --universal` builds an app that runs on both Apple Silicon and Intel Macs. It builds each architecture separately and merges them with `lipo`, so the Command Line Tools are enough; Xcode is not required.

`./build-app.sh` without `--install` builds `dist/Shorty.app` with the release's bundle ID; that is what the release workflow uses.

**Agents installing or relaunching Shorty:** launch it exactly as if the user double-clicked it in Finder, with `open "/Applications/Shorty Dev.app"` for a local build or `open /Applications/Shorty.app` for the release. That hands the app to launchd, so it is not a child of your process and keeps running after the harness or terminal closes. `./build-app.sh --install` already relaunches it this way. Never start the raw binary inside the bundle, and never run it as a background `&` job, a supervised service, or anything else tied to the agent session.

## Signing

`build-app.sh` signs the app ad-hoc by default. An ad-hoc signature changes with
every build, so macOS treats each reinstall as a different app and drops its
Accessibility approval. Creating one local signing identity keeps the signature
stable and the approval with it.

Make the identity once:

```bash
Packaging/make-signing-identity.sh
```

It creates a self-signed `Code Signing` certificate named `Shorty Local
Signing` in the login keychain and lets `codesign` use its key. Rerunning it
does nothing once the identity exists.

`build-app.sh` picks it up automatically on the next build. Use another name by
setting `SHORTY_SIGN_IDENTITY`. With no identity present the build still works,
signs ad-hoc, and warns that the permission will reset.

A self-signed certificate is normally untrusted, so `security find-identity -p
codesigning` lists nothing even when signing works. The build therefore tries
the identity and falls back only if `codesign` refuses it.

Approve Accessibility once more after the first signed build: the signature
changes from ad-hoc to the new identity, which macOS sees as a new app. From
then on the approval survives reinstalls.

## Releasing

Pushing a `v*` tag runs `.github/workflows/release.yml`. It builds a universal
(arm64 + x86_64) app stamped with the tag's version, signs it, and publishes
`Shorty.zip` on GitHub Releases, which `install.sh` downloads.

```bash
git tag v0.4.0 && git push origin v0.4.0
```

Releases are signed with a self-signed identity kept in repo secrets, not a
Developer ID. That is enough because `install.sh` downloads with `curl`, which
does not quarantine the app, so Gatekeeper never checks it, and the fixed
signature keeps Accessibility approval across updates. A zip downloaded in a
browser is quarantined and blocked; point people at the install command.

Create the secrets once, with the `gh` CLI logged in:

```bash
Packaging/make-signing-identity.sh --github-secret
```

Do not rerun it: a new identity changes the release signature, and everyone
has to approve Accessibility again. The release fails rather than signing
ad-hoc when the secrets are missing.

## Development Build

```bash
./build.sh   # build
./run.sh     # run with repo-local ./config.yaml (gitignored), builds once if missing
```

`run.sh` starts the raw binary, so it runs under your terminal's Accessibility approval rather than an app's.

If the project directory moved and SwiftPM has stale module-cache paths, `build.sh` cleans and retries once.

## Command Line

```text
Shorty [--config PATH]                       Run (default config: ~/.shorty/config.yaml)
Shorty --validate-config [--config PATH]     Validate config and exit
Shorty --list-windows [--verbose]            Print accessible windows and match values
Shorty --help
```

## Icons

The menu bar cup and the app icon (the same cup, full and steaming, white on
a charcoal tile) both come from `Sources/Shorty/CupGlyph.swift`:
`build-app.sh` runs `Packaging/make-icon.sh`, which draws the icon from it, so
a change to the cup shows in both on the next build. Release builds also
refresh the README's icon and cup images in `assets/`.
