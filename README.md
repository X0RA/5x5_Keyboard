# X0RA 5x5

This repository stages the X0RA 5x5 QMK/VIA support files before they are split across the upstream QMK and VIA repositories.

The keyboard is a QMK/VIA port of the Winry 25tc: a 5x5 25-key macropad with 40 WS2812 RGB LEDs, based on an atmega32u4. It was purchased from [AliExpress](https://www.aliexpress.com/item/1005002559266513.html).

## Repository Layout

* QMK keyboard source: `5x5/`
* VIA keymap source: `via-userspace/keyboards/x0ra/5x5/keymaps/via/`
* VIA keyboard definition: `5x5/x0ra_5x5_via.json`
* Original seller firmware archive: `original_firmware.zip`

## Local Build Scripts

The helper scripts build the VIA firmware locally by syncing this repo into a QMK firmware checkout.

By default they use:

```text
QMK_VENV=$HOME/qmk-env
QMK_HOME=$HOME/qmk_firmware
```

You can override either path:

```bash
QMK_VENV=/path/to/qmk-env QMK_HOME=/path/to/qmk_firmware ./compile.sh
```

### QMK Environment Setup

Create a Python virtualenv for QMK:

```bash
python3 -m venv ~/qmk-env
source ~/qmk-env/bin/activate
python3 -m pip install --upgrade pip
python3 -m pip install qmk
```

Then set up or clone QMK firmware:

```bash
qmk setup -H ~/qmk_firmware
```

After that, the helper scripts can activate the virtualenv and run QMK commands without depending on your shell environment.

### Compile

```bash
./compile.sh
```

This syncs `5x5/` into `~/qmk_firmware/keyboards/x0ra/5x5/`, temporarily installs the VIA keymap from `via-userspace/`, and builds the VIA firmware.

### Flash

```bash
./flash.sh
```

This does the same sync/build step, then flashes the keyboard over atmel-dfu.

## Configuration Notes

* USB IDs: `0xAE49` was derived from `X0RA`; `0x6E6F` was derived from `5x5K` using a base64 + mod16 scheme.
* Matrix rows are AVR pins `E6`, `F0`, `D6`, `D2`, `B6`, ordered top to bottom.
* Matrix columns are AVR pins `F5`, `C7`, `B7`, `B2`, `B4`, ordered left to right.
* Diodes are `COL2ROW`: column is anode (+), row is cathode (-, marked side).
* The layout labels in `keyboard.json` preserve the old `Kxy (row pin,col pin)` annotations from the classic `info.json`.
* RGB is a 40 LED WS2812 chain on `D5`. Brightness is capped at `150`.
* RGB animations are enabled individually so VIA's Lighting effect menu has effects to pick from.
* LTO is enabled to keep the firmware small enough for the atmega32u4.
* Mouse keys, extra media/system keys, NKRO, Bootmagic Lite, and RGB lighting are enabled.
* The original classic QMK files were generated from [KBFirmware JSON to QMK Parser](https://noroadsleft.github.io/kbf_qmk_converter/).

## VIA Lighting

The VIA keymap lights only the top-left key's LED with the active layer's colour:

* Layer 0: spring green
* Layer 1: yellow
* Layer 2: azure
* Layer 3: pink

The rest of the strip is controlled from VIA's Lighting menu. If a different LED reacts to layer changes, adjust `LAYER_LED` in the VIA keymap to the correct index from `0` to `39`.
