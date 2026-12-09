#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
target_dir="${HOME}/.config/raycast/ai"

mkdir -p "$target_dir"
envsubst < "$script_dir/providers.yaml.template" > "$target_dir/providers.yaml"
echo "Rendered $target_dir/providers.yaml"

