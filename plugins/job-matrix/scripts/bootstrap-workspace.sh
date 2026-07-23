#!/usr/bin/env bash
set -euo pipefail

target_dir="${1:-$PWD}"
script_dir="$(cd "$(dirname "$0")" && pwd)"

if [[ -d "$script_dir/../plugins/job-matrix/assets/workspace-template" ]]; then
  template_dir="$script_dir/../plugins/job-matrix/assets/workspace-template"
elif [[ -d "$script_dir/../assets/workspace-template" ]]; then
  template_dir="$script_dir/../assets/workspace-template"
else
  echo "Job Matrix workspace templates were not found." >&2
  exit 1
fi

mkdir -p "$target_dir/context" "$target_dir/outputs/job-search" "$target_dir/job-packets"

copy_if_missing() {
  source_path="$1"
  destination_path="$2"
  if [[ -e "$destination_path" ]]; then
    echo "kept existing: $destination_path"
  else
    cp "$source_path" "$destination_path"
    echo "created: $destination_path"
  fi
}

copy_if_missing "$template_dir/AGENTS.md" "$target_dir/AGENTS.md"
copy_if_missing "$template_dir/candidate-profile.template.md" "$target_dir/context/candidate-profile.md"
copy_if_missing "$template_dir/CURRENT_STATE.template.md" "$target_dir/context/CURRENT_STATE.md"
copy_if_missing "$template_dir/Job_Matrix.template.xlsx" "$target_dir/outputs/job-search/Job_Matrix.xlsx"

touch "$target_dir/.gitignore"
while IFS= read -r ignore_rule; do
  [[ -z "$ignore_rule" ]] && continue
  if ! grep -Fqx "$ignore_rule" "$target_dir/.gitignore"; then
    printf '%s\n' "$ignore_rule" >> "$target_dir/.gitignore"
  fi
done < "$template_dir/gitignore.job-matrix"
echo "verified private Git exclusions: $target_dir/.gitignore"

echo "Job Matrix workspace is ready at: $target_dir"
