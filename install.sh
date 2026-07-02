#!/usr/bin/env bash
set -euo pipefail

REPO_RAW_URL="${REPO_RAW_URL:-https://raw.githubusercontent.com/notmayo/post-update-check/main}"

BIN_DIR="${HOME}/.local/bin"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/post-update-check"
SCRIPT_PATH="${BIN_DIR}/post-update-check"
CONFIG_PATH="${CONFIG_DIR}/config"

mkdir -p "$BIN_DIR" "$CONFIG_DIR"

curl -fsSL "${REPO_RAW_URL}/post-update-check" -o "$SCRIPT_PATH"
chmod +x "$SCRIPT_PATH"

if [[ ! -f "$CONFIG_PATH" ]]; then
  cat > "$CONFIG_PATH" <<'EOF'
# post-update-check config

# Space-separated kernel modules that matter to you.
# These are checked against installed target kernels, not just the running kernel.
# Examples:
# CRITICAL_MODULES="evdi"
# CRITICAL_MODULES="evdi hid-logitech vboxdrv zfs"
CRITICAL_MODULES=""

# true = missing critical modules fail the script
# false = missing critical modules only warn
CRITICAL_MODULES_ARE_FAILURES=true

# Allow expected local/runtime state differences
ALLOW_SYSTEMD_JOURNAL_GID_MISMATCH=true
ALLOW_NEW_LG4FF_HID_LOGITECH_OVERRIDE=true
EOF
fi

echo
echo "Installed: $SCRIPT_PATH"
echo "Config:    $CONFIG_PATH"
echo

if ! echo "$PATH" | tr ':' '\n' | grep -qx "$BIN_DIR"; then
  echo "Note: $BIN_DIR is not in your PATH."
  echo "Add this to your shell config:"
  echo "  export PATH=\"\$HOME/.local/bin:\$PATH\""
  echo
fi

echo "Run:"
echo "  post-update-check"
