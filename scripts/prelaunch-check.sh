#!/usr/bin/env bash
# Fails if anything that must not go live is still in the site.
# Run from the repo root:  bash scripts/prelaunch-check.sh
cd "$(dirname "$0")/.." || exit 2
fail=0
check () {  # $1 = label, $2 = fixed string to look for
  if grep -n -F -- "$2" index.html > /tmp/aprilready-check.txt; then
    echo "NOT READY: $1"; sed 's/^/    line /' /tmp/aprilready-check.txt; fail=1
  fi
}
check "owner name placeholder in footer"      "[Owner full name]"
check "business address placeholder in footer" "[Business address"
check "privacy and terms still marked as drafts" "drafts pending review"
check "preview label still showing"            "Preview 1"
check "preview toast text still present"       "This is a preview"
check "buy buttons not yet linked to the shop" 'type="button" class="btn small buy"'
check "practice pack button not yet linked"    'type="button" class="btn buy"'
if [ $fail -eq 0 ]; then echo "READY: no launch blockers found in index.html"; else echo; echo "Fix the items above before the site goes live."; fi
exit $fail
