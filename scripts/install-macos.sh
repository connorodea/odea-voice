#!/bin/bash
set -euo pipefail

if [[ "$(uname -s)" != "Darwin" ]]; then
  printf 'This installer requires macOS.\n' >&2
  exit 1
fi

odea_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
odea_destination="${ODEA_VOICE_APP_DIR:-$HOME/Applications}/Odea Voice.app"
odea_build_only=false
odea_open=true
for odea_argument in "$@"; do
  case "$odea_argument" in
    --build-only) odea_build_only=true ;;
    --no-open) odea_open=false ;;
    *) printf 'Usage: %s [--build-only] [--no-open]\n' "$0" >&2; exit 2 ;;
  esac
done

for odea_tool in bun cargo cmake xcrun; do
  if ! command -v "$odea_tool" >/dev/null 2>&1; then
    printf 'Required build tool is missing: %s. See README.md.\n' "$odea_tool" >&2
    exit 1
  fi
done
xcrun --find clang >/dev/null

if [[ "$odea_build_only" == false && ( -e "$odea_destination" || -L "$odea_destination" ) ]]; then
  printf 'An app already exists at %s. It has been preserved.\n' "$odea_destination" >&2
  printf 'Use --build-only to produce a new bundle without changing the installed app.\n' >&2
  exit 1
fi

cd "$odea_root"
bun install --frozen-lockfile
bun run tauri build --bundles app
odea_target="${CARGO_TARGET_DIR:-$odea_root/src-tauri/target}"
odea_bundle="$odea_target/release/bundle/macos/Odea Voice.app"
if [[ ! -d "$odea_bundle" ]]; then
  printf 'Expected app bundle was not produced at %s\n' "$odea_bundle" >&2
  exit 1
fi
codesign --verify --deep --strict "$odea_bundle"
odea_identifier=$(/usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$odea_bundle/Contents/Info.plist")
if [[ "$odea_identifier" != 'com.connorodea.odeavoice' ]]; then
  printf 'Refusing to install unexpected app identifier: %s\n' "$odea_identifier" >&2
  exit 1
fi

if [[ "$odea_build_only" == true ]]; then
  printf 'Built and signature-checked: %s\n' "$odea_bundle"
  exit 0
fi

mkdir -p "$(dirname "$odea_destination")"
# Check again because a build can take several minutes.
if [[ -e "$odea_destination" || -L "$odea_destination" ]]; then
  printf 'Destination appeared during the build; nothing was replaced.\n' >&2
  exit 1
fi
ditto "$odea_bundle" "$odea_destination"
codesign --verify --deep --strict "$odea_destination"
printf 'Installed: %s\n' "$odea_destination"
printf 'Open Odea Voice, grant Microphone and Accessibility, and choose a model.\n'
printf 'Dictate with Control + Option + Space; Escape cancels.\n'
if [[ "$odea_open" == true ]]; then
  open "$odea_destination"
fi
