#!/usr/bin/env bash
# Fails when the organization profile or its community files repeat a claim that
# contradicts Mozia Core 1.0, or drop something the profile must state.
#
# Usage: scripts/check-claims.sh [root]   (default: the repository root)
# Exit 0 = clean, 1 = at least one problem found.
set -euo pipefail

root="${1:-$(cd "$(dirname "$0")/.." && pwd)}"
cd "$root"

targets=(profile/README.md CODE_OF_CONDUCT.md PULL_REQUEST_TEMPLATE.md ISSUE_TEMPLATE)
fail=0

forbid() {
  local label="$1" pattern="$2"
  local hits
  hits="$(grep -rnIE -e "$pattern" "${targets[@]}" 2>/dev/null || true)"
  if [[ -n "$hits" ]]; then
    echo "FORBIDDEN CLAIM: ${label}"
    echo "$hits" | sed 's/^/  /'
    fail=1
  fi
}

require() {
  local label="$1" pattern="$2" file="$3"
  if ! grep -qE -e "$pattern" "$file" 2>/dev/null; then
    echo "MISSING: ${label} (${file})"
    fail=1
  fi
}

forbid 'unsupported PostgreSQL version (Core 1.0 supports PostgreSQL 16)' 'PostgreSQL (1[0-5]|17|18)([^0-9]|$)'
forbid 'wrong Core repository (Mozia-Platform/mozia)'                     'Mozia-Platform/mozia([^-A-Za-z0-9_.]|\.git|$)'
forbid 'dead docs host (Pages not deployed)'                              'mozia-platform\.github\.io'
forbid 'MIT licence (the project is Apache-2.0)'                          '(^|[^A-Za-z])MIT([^A-Za-z]|$)'
forbid 'invented metric'                                                  '1\.2k'
forbid 'push or cloud functions sold as a feature'                        'FCM|APNS|beforeSave'
forbid 'hosted tier'                                                      '[Ff]ree (cloud )?tier|requests/month'
forbid 'native SDKs described as unpublished (1.0.0 is published)'        'development and not published|mozia_flutter 0\.2\.0|io\.mozia:mozia-android'

require 'Flutter SDK in the profile ecosystem'          'mozia-flutter'   profile/README.md
require 'Flutter SDK in the feature template'           'mozia_flutter'   ISSUE_TEMPLATE/feature_request.md
require 'PostgreSQL 16 named as the supported engine'   'PostgreSQL 16'   profile/README.md
require 'Code of Conduct reporting contact'             '[A-Za-z0-9._-]+@[A-Za-z0-9.-]+\.[a-z]+' CODE_OF_CONDUCT.md

if [[ "$fail" -ne 0 ]]; then
  echo "check-claims: FAILED"
  exit 1
fi
echo "check-claims: OK"
