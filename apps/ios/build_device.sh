#!/bin/bash
# Build Oura Reader from a clean clone: Rust core (both slices) + Xcode project.
# Model free: uses project-ci.yml only, never project.yml (libtorch + Oura models).
#
#   apps/ios/build_device.sh
#
# Then open apps/ios/OuraApp/OuraApp.xcodeproj, pick your iPhone and press Run.
set -euo pipefail
cd "$(dirname "$0")"
IOS="$PWD"
APP="$IOS/OuraApp"

# Homebrew's rustup is keg-only; pick it up if it is not on PATH yet.
if ! command -v cargo >/dev/null && [ -x /opt/homebrew/opt/rustup/bin/cargo ]; then
  export PATH="/opt/homebrew/opt/rustup/bin:$PATH"
fi
for tool in cargo rustup xcodegen xcodebuild; do
  command -v "$tool" >/dev/null || { echo "error: $tool not found. See 'Build Oura Reader' in README.md." >&2; exit 1; }
done

if [ ! -f "$APP/Local.xcconfig" ]; then
  echo "error: apps/ios/OuraApp/Local.xcconfig is missing." >&2
  echo "  cp apps/ios/OuraApp/Local.xcconfig.example apps/ios/OuraApp/Local.xcconfig" >&2
  echo "  then set DEVELOPMENT_TEAM to your Apple team id." >&2
  exit 1
fi

"$IOS/build-xcframework.sh"

echo "==> generate OuraApp.xcodeproj (model free)"
cd "$APP"
xcodegen generate --spec project-ci.yml
echo "✓ $APP/OuraApp.xcodeproj"
