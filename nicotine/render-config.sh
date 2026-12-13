#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
target_dir="${HOME}/.config/nicotine"

if [[ -z "${NICOTINE_PASSWORD:-}" ]]; then
  echo "Set NICOTINE_PASSWORD in your environment first." >&2
  exit 1
fi

mkdir -p "$target_dir"
sed "s/__NICOTINE_PASSWORD__/${NICOTINE_PASSWORD}/" \
  "$script_dir/config.template" > "$target_dir/config"
chmod 600 "$target_dir/config"
echo "Rendered $target_dir/config"
