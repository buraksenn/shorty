#!/usr/bin/env bash
# Installs or updates Shorty from the latest GitHub release:
#
#   curl -fsSL https://raw.githubusercontent.com/cmlad/shorty/main/install.sh | bash
#
# Installs to /Applications, or ~/Applications when /Applications is not
# writable. SHORTY_INSTALL_DIR picks another folder; SHORTY_DOWNLOAD_URL
# another zip.
set -euo pipefail

# Everything runs from main, so a download cut short by the pipe runs nothing.
main() {
  local url="${SHORTY_DOWNLOAD_URL:-https://github.com/cmlad/shorty/releases/latest/download/Shorty.zip}"

  if [[ "$(uname -s)" != Darwin ]]; then
    echo "Shorty runs on macOS only." >&2
    exit 1
  fi

  local macos_major
  macos_major="$(sw_vers -productVersion | cut -d. -f1)"
  if (( macos_major < 13 )); then
    echo "Shorty needs macOS 13 or later; this Mac runs $(sw_vers -productVersion)." >&2
    exit 1
  fi

  local install_dir="${SHORTY_INSTALL_DIR:-}"
  if [[ -z "${install_dir}" ]]; then
    if [[ -w /Applications ]]; then
      install_dir=/Applications
    else
      install_dir="${HOME}/Applications"
    fi
  fi
  mkdir -p "${install_dir}"

  local work_dir
  work_dir="$(mktemp -d)"
  trap "rm -rf '${work_dir}'" EXIT

  echo "Downloading ${url}"
  curl -fL --progress-bar -o "${work_dir}/Shorty.zip" "${url}"
  ditto -x -k "${work_dir}/Shorty.zip" "${work_dir}"
  if [[ ! -d "${work_dir}/Shorty.app" ]]; then
    echo "The download has no Shorty.app in it." >&2
    exit 1
  fi
  # curl sets no quarantine flag, but clear any so Gatekeeper never blocks the
  # self-signed app.
  xattr -dr com.apple.quarantine "${work_dir}/Shorty.app" 2>/dev/null || true

  if pgrep -x Shorty >/dev/null 2>&1; then
    echo "Quitting the running Shorty"
    pkill -x Shorty || true
    for _ in $(seq 50); do
      pgrep -x Shorty >/dev/null 2>&1 || break
      sleep 0.1
    done
  fi

  local app="${install_dir}/Shorty.app"
  rm -rf "${app}"
  ditto "${work_dir}/Shorty.app" "${app}"
  open "${app}"

  local version
  version="$(defaults read "${app}/Contents/Info.plist" CFBundleShortVersionString 2>/dev/null || echo "?")"
  cat <<EOF

Shorty ${version} is installed in ${app} and running: look for the cup in the menu bar.

First install only:
  1. Allow Shorty in System Settings > Privacy & Security > Accessibility
     (macOS asks on first launch). Updates keep this approval.
  2. Try option+space (command box), cmd+shift+v (clipboard history)
     and ctrl+option+arrows (snap windows).
  3. For your own app keys, snippets and clocks:
       https://github.com/cmlad/shorty#make-it-yours

Rerun the same command to update.
EOF
}

main "$@"
