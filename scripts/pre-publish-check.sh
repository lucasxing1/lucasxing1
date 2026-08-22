#!/bin/sh
set -eu

repo_root=$(git rev-parse --show-toplevel)
cd "$repo_root"

if ! command -v git >/dev/null 2>&1; then
  echo "Blocked: git is required for the pre-publish check."
  exit 1
fi

secret_pattern='-----BEGIN (RSA|EC|OPENSSH|DSA|PGP) PRIVATE KEY-----|gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|sk-[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{16}|AIza[0-9A-Za-z_-]{30,}|xox[baprs]-[A-Za-z0-9-]{10,}|eyJ[A-Za-z0-9_-]{20,}\.[A-Za-z0-9_-]{20,}\.[A-Za-z0-9_-]{10,}'
privacy_pattern="/Users""/|C:\\\\Users\\\\|[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}"
employer_pattern='京''东|百''度|JD''\.com|Bai''du'

scan_pattern() {
  label=$1
  pattern=$2
  matches=$(git grep -I -l -E "$pattern" HEAD -- 2>/dev/null || true)
  if [ -n "$matches" ]; then
    echo "Blocked: $label detected in:"
    echo "$matches"
    return 1
  fi
}

failed=0
scan_pattern "possible secret" "$secret_pattern" || failed=1
scan_pattern "possible personal data" "$privacy_pattern" || failed=1
scan_pattern "employer-specific reference" "$employer_pattern" || failed=1

if [ "$failed" -ne 0 ]; then
  echo "Nothing was pushed. Remove or safely replace the flagged content."
  exit 1
fi

head_commit=$(git rev-parse HEAD)
approval_file="$repo_root/.git/privacy-review-ok"

if [ "${1:-}" = "--approve" ]; then
  printf '%s\n' "$head_commit" > "$approval_file"
  echo "Automatic scan passed. Manual privacy review recorded for $head_commit."
  exit 0
fi

approved_commit=""
if [ -f "$approval_file" ]; then
  approved_commit=$(sed -n '1p' "$approval_file")
fi

if [ "$approved_commit" != "$head_commit" ]; then
  echo "Blocked: this commit has not received a fresh manual privacy review."
  echo "Complete PRIVACY_CHECKLIST.md, then run scripts/pre-publish-check.sh --approve."
  exit 1
fi

echo "Pre-publish security gate passed for $head_commit."
