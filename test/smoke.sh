#!/usr/bin/env bash
# Smoke tests for asdf-cangjie plugin scripts.
set -euo pipefail

BIN_DIR="$(cd "$(dirname "$0")/../bin" && pwd)"
PASS=0
FAIL=0

pass() {
  echo "  PASS $1"
  PASS=$((PASS + 1))
}
fail() {
  echo "  FAIL $1: $2"
  FAIL=$((FAIL + 1))
}

echo "=== asdf-cangjie smoke tests ==="
echo ""

# ── Scripts exist and are executable ───────────────────────
echo "[bin] All required scripts present and executable"
missing=""
for script in download install list-all latest-stable exec-env list-bin-paths; do
  [ -x "$BIN_DIR/$script" ] || missing="$missing $script"
done
if [ -z "$missing" ]; then
  pass "all scripts executable"
else
  fail "bin" "missing or not executable:$missing"
fi

# ── list-all ───────────────────────────────────────────────
echo "[list-all] Returns a version list"
output="$(bash "$BIN_DIR/list-all" 2>/dev/null || true)"
if grep -qE '^[0-9]+\.[0-9]+\.[0-9]+' <<<"$output"; then
  pass "list-all returns versions"
else
  fail "list-all" "no version found in: $output"
fi

# ── latest-stable ─────────────────────────────────────────
echo "[latest-stable] Returns a stable version"
output="$(bash "$BIN_DIR/latest-stable" 2>/dev/null || true)"
if [[ "$output" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  pass "latest-stable: $output"
else
  fail "latest-stable" "unexpected: $output"
fi

# ── exec-env ──────────────────────────────────────────────
echo "[exec-env] Exports variables when sourced"
vars="$(ASDF_INSTALL_PATH=/tmp/test-cj \
  bash -c 'set -a; . "$1" 2>/dev/null; echo "HOME=$CANGJIE_HOME"' _ "$BIN_DIR/exec-env")"
if grep -q "HOME=/tmp/test-cj" <<<"$vars"; then
  pass "exec-env sets CANGJIE_HOME"
else
  fail "exec-env" "expected HOME=/tmp/test-cj, got: $vars"
fi

# ── download: unknown version ──────────────────────────────
echo "[download] Reports Not Found for an unknown version"
output="$(CANGJIE_MANIFEST_URL=file:///nonexistent/versions.json \
  ASDF_INSTALL_TYPE=version ASDF_INSTALL_VERSION=9.9.9 ASDF_DOWNLOAD_PATH=/tmp/nonexist \
  bash "$BIN_DIR/download" 2>&1 || true)"
if grep -q "Not Found" <<<"$output"; then
  pass "download reports 'Not Found' for an unknown version"
else
  fail "download" "expected 'Not Found', got: $(echo "$output" | head -1)"
fi

# ── install: missing download ──────────────────────────────
echo "[install] Fails cleanly without a downloaded tarball"
output="$(ASDF_INSTALL_TYPE=version ASDF_INSTALL_VERSION=1.1.3 \
  ASDF_INSTALL_PATH=/tmp/test-install ASDF_DOWNLOAD_PATH=/tmp/no-such-file \
  bash "$BIN_DIR/install" 2>&1 || true)"
if grep -q "download not found" <<<"$output"; then
  pass "install reports a missing download"
else
  fail "install" "expected 'download not found', got: $(echo "$output" | head -1)"
fi

# ── Results ────────────────────────────────────────────────
echo ""
echo "=== Results: $PASS passed, $FAIL failed ==="
[ "$FAIL" -eq 0 ] || exit 1
