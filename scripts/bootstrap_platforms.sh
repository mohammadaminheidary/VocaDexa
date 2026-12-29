#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")/.."

missing_platforms=()
for platform in android ios macos windows; do
  if [[ -e "$platform" || -L "$platform" ]]; then
    printf 'Keeping existing %s path.\n' "$platform"
  else
    missing_platforms+=("$platform")
  fi
done

if [[ ${#missing_platforms[@]} -eq 0 ]]; then
  exit 0
fi

if ! command -v flutter >/dev/null; then
  printf 'Flutter is required to generate missing platform projects.\n' >&2
  exit 1
fi

# Generate on the same volume and move only the requested runners into place.
staging_dir="$(mktemp -d ./.bootstrap-platforms.XXXXXX)"
trap 'rm -rf -- "$staging_dir"' EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

platform_list="$(IFS=,; printf '%s' "${missing_platforms[*]}")"
flutter create --platforms="$platform_list" --org com.vocadexa \
  --project-name vocadexa --template app --no-pub "$staging_dir"

for platform in "${missing_platforms[@]}"; do
  if [[ ! -d "$staging_dir/$platform" ]]; then
    printf 'Flutter did not generate %s. Check the platform settings in flutter config.\n' "$platform" >&2
    exit 1
  fi
done

for platform in "${missing_platforms[@]}"; do
  mv -n -- "$staging_dir/$platform" .
  if [[ -d "$staging_dir/$platform" ]]; then
    printf 'Keeping existing %s path.\n' "$platform"
  else
    printf 'Added %s runner.\n' "$platform"
  fi
done

# Flutter uses this file to track runner template revisions.
if [[ ! -e .metadata && ! -L .metadata ]]; then
  mv -n -- "$staging_dir/.metadata" .
fi
