#!/usr/bin/env bash
# Second Brain OS — hands setup. Checks (and where safe, installs) the tools behind
# /brain-transcript, /brain-browse and /brain-leads. Safe to run more than once.
# Set HANDS_NO_INSTALL=1 to only check, never install.
set -uo pipefail

ok=0; warn=0; fail=0
pass(){ printf "  OK    %s\n" "$1"; ok=$((ok+1)); }
note(){ printf "  WARN  %s\n" "$1"; warn=$((warn+1)); }
bad(){  printf "  FAIL  %s\n" "$1"; fail=$((fail+1)); }
have(){ command -v "$1" >/dev/null 2>&1; }
install_ok(){ [ "${HANDS_NO_INSTALL:-0}" != "1" ]; }

printf "\nSecond Brain OS — hands setup\n\n"

printf "Call transcripts (/brain-transcript)\n"
if have python3; then pass "python3 $(python3 --version 2>&1 | awk '{print $2}') (the grabber needs nothing else)"
else bad "python3 missing — install Python 3"; fi

printf "\nYour browser (/brain-browse)\n"
if ! have uv && install_ok; then
  echo "  installing uv..."
  curl -LsSf https://astral.sh/uv/install.sh | sh >/dev/null 2>&1 || true
  export PATH="$HOME/.local/bin:$PATH"
fi
if have uv; then pass "uv $(uv --version 2>&1 | awk '{print $2}')"; else note "uv not available — see https://astral.sh/uv"; fi
if have browser-harness; then
  pass "browser-harness installed"
elif have uv && have git && install_ok; then
  BH="${BROWSER_HARNESS_DIR:-$HOME/Developer/browser-harness}"
  mkdir -p "$(dirname "$BH")"
  [ -d "$BH" ] || git clone -q https://github.com/browser-use/browser-harness "$BH" 2>/dev/null
  if [ -d "$BH" ] && (cd "$BH" && uv tool install -e . >/dev/null 2>&1); then
    export PATH="$HOME/.local/bin:$PATH"
    have browser-harness && pass "browser-harness installed -> $BH" || note "installed but not on PATH — add \$HOME/.local/bin to PATH"
  else
    note "could not install browser-harness (no network?) — see docs/BROWSER.md"
  fi
else
  note "browser-harness missing — see docs/BROWSER.md"
fi

printf "\nScraping + email verification (/brain-leads)\n"
if have npm; then
  if have apify; then pass "apify CLI present"
  elif install_ok; then
    npm install -g apify-cli >/dev/null 2>&1 && pass "apify CLI installed" || note "apify install failed — run: npm install -g apify-cli"
  else note "apify CLI missing — npm install -g apify-cli"; fi
  if [ -f "$HOME/.apify/auth.json" ]; then pass "apify logged in"
  else note "apify not logged in — free account at apify.com, then: apify login"; fi
else
  note "npm missing — install Node.js to use /brain-leads (everything else works without it)"
fi

printf "\n%d ok, %d warnings, %d failures\n\n" "$ok" "$warn" "$fail"
cat <<'MSG'
Two steps only you can do (see docs/HANDS.md):
  1. Browser: chrome://inspect/#remote-debugging -> tick "Allow remote debugging" -> Allow.
     Test: browser-harness <<< 'print(page_info())'
  2. Apify: sign up free at apify.com, then run: apify login
MSG
[ "$fail" -eq 0 ]
