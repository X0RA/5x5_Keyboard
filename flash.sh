#!/usr/bin/env bash
#
# Flash the built firmware to the keyboard, and only to the keyboard you put
# into bootloader mode:
#
#   Bus 001 Device 010: ID 03eb:2ff4 Atmel Corp. atmega32u4 DFU bootloader
#
# qmk builds first, then waits for that DFU device to appear and flashes it.
#
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$SCRIPT_DIR/5x5"
VIA_SRC="$SCRIPT_DIR/via-userspace/keyboards/x0ra/5x5/keymaps/via"
QMK_VENV="${QMK_VENV:-$HOME/qmk-env}"
QMK_HOME="${QMK_HOME:-$HOME/qmk_firmware}"
DEST="$QMK_HOME/keyboards/x0ra/5x5"
VIA_DEST="$DEST/keymaps/via"
KB="x0ra/5x5"
KM="via"

# Sync the upstream-clean QMK source, then temporarily install the VIA keymap
# from via-userspace for this local flash.
if [[ ! -f "$QMK_VENV/bin/activate" ]]; then
    echo "QMK virtualenv not found: $QMK_VENV" >&2
    echo "Set QMK_VENV=/path/to/venv or create one first." >&2
    exit 1
fi

if [[ ! -d "$QMK_HOME" ]]; then
    echo "QMK firmware checkout not found: $QMK_HOME" >&2
    echo "Set QMK_HOME=/path/to/qmk_firmware or clone/setup QMK first." >&2
    exit 1
fi

source "$QMK_VENV/bin/activate"
mkdir -p "$DEST"
rsync -a --delete "$SRC/" "$DEST/"
mkdir -p "$VIA_DEST"
rsync -a --delete "$VIA_SRC/" "$VIA_DEST/"

cleanup() {
    rm -rf "$VIA_DEST"
}
trap cleanup EXIT

cat <<'EOF'

=== Flashing X0RA 5x5 (via) ===
qmk will build, then wait for the keyboard in atmel-dfu bootloader mode
(USB ID 03eb:2ff4).

When you see "Waiting for USB device to be in bootloader mode...":
  -> hold the TOP-LEFT key and re-plug the keyboard (Bootmagic Lite)
     (or tap the physical reset button)

IMPORTANT: make sure ONLY this keyboard is in bootloader mode. dfu-programmer
flashes whichever 03eb:2ff4 device it finds, so don't have another atmega32u4
board sitting in DFU at the same time.

EOF

qmk flash -kb "$KB" -km "$KM"
