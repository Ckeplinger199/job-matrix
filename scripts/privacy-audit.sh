#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "$0")/.." && pwd)"
cd "$repo_dir"

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  mapfile_command=(git ls-files -co --exclude-standard)
else
  mapfile_command=(find . -type f -not -path './.git/*')
fi

file_list="$(mktemp)"
trap 'rm -f "$file_list"' EXIT
"${mapfile_command[@]}" | sed 's#^\./##' | sort -u > "$file_list"

for forbidden in '*.eml' '*.mbox' '*.pdf' '*.docx' '*.doc' '*.zip' '*.tar' '*.gz' '*.7z' '*.sqlite' '*.db' '*.pem' '*.key'; do
  if grep -E "${forbidden//\*/.*}$" "$file_list" >/dev/null 2>&1; then
    echo "privacy audit failed: forbidden file type matches $forbidden" >&2
    exit 1
  fi
done

pii_pattern='/Users/[^/[:space:]]+|[A-Z0-9._%+-]+@(gmail|icloud|outlook|yahoo|protonmail)\.[A-Z]{2,}|linkedin\.com/in/[A-Z0-9_-]+|(^|[^0-9])\+?1?[[:space:].-]*\(?[2-9][0-9]{2}\)?[[:space:].-]*[0-9]{3}[[:space:].-]*[0-9]{4}([^0-9]|$)'
secret_pattern='-----BEGIN [A-Z ]*PRIVATE KEY-----|AIza[0-9A-Za-z_-]{20,}|gh[opsu]_[0-9A-Za-z]{20,}|AKIA[0-9A-Z]{16}|sk-[A-Za-z0-9_-]{20,}'

text_files="$(mktemp)"
trap 'rm -f "$file_list" "$text_files"' EXIT
while IFS= read -r path; do
  [[ "$path" == "scripts/privacy-audit.sh" ]] && continue
  if file "$path" | grep -qi 'text\|json\|xml\|yaml\|empty'; then
    printf '%s\n' "$path" >> "$text_files"
  fi
done < "$file_list"

if [[ -s "$text_files" ]] && xargs rg -n -i -e "$pii_pattern" -e "$secret_pattern" < "$text_files"; then
  echo "privacy audit failed: personal or secret-like content found" >&2
  exit 1
fi

while IFS= read -r workbook; do
  if unzip -p "$workbook" xl/sharedStrings.xml 2>/dev/null | rg -n -i -e "$pii_pattern" -e "$secret_pattern"; then
    echo "privacy audit failed: personal or secret-like content found inside $workbook" >&2
    exit 1
  fi
done < <(grep -E '\.xlsx$' "$file_list" || true)

echo "privacy audit passed: no blocked personal data, secret patterns, or forbidden source artifacts found"
