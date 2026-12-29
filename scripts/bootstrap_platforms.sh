#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
command -v flutter >/dev/null || { echo "Install Flutter first."; exit 1; }
if [[ -d android || -d ios ]]; then
  echo "Native project already exists; inspect it before regenerating."
  exit 1
fi
flutter create --platforms=android,ios --org com.vocadexa --project-name vocadexa --no-pub .
flutter pub get
