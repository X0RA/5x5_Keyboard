#!/usr/bin/env bash
#
# Build the X0RA 5x5 firmware.
#   - activates the qmk virtualenv
#   - rsyncs this source into the qmk_firmware keyboards tree
#   - temporarily installs the VIA keymap from via-userspace
#   - compiles the `via` keymap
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

# QMK master rejects `keymaps/via` inside keyboard source. Keep the source tree
# upstream-clean, then install the VIA keymap only for this local build.
mkdir -p "$DEST"
rsync -a --delete "$SRC/" "$DEST/"
mkdir -p "$VIA_DEST"
rsync -a --delete "$VIA_SRC/" "$VIA_DEST/"

cleanup() {
    rm -rf "$VIA_DEST"
}
trap cleanup EXIT

qmk compile -kb "$KB" -km "$KM"
