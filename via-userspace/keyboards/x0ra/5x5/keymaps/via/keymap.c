// Copyright 2026 X0RA
// SPDX-License-Identifier: GPL-2.0-or-later

#include QMK_KEYBOARD_H

enum layers { _LAYER_ZERO, _LAYER_ONE, _LAYER_TWO, _LAYER_THREE };

const uint16_t PROGMEM keymaps[][MATRIX_ROWS][MATRIX_COLS] = {
    [_LAYER_ZERO] = LAYOUT(
        TO(1),     KC_PSLS,   KC_PAST,   KC_PMNS,   KC_DEL,
        KC_PGUP,   KC_P7,     KC_P8,     KC_P9,     KC_MNXT,
        KC_PGDN,   KC_P4,     KC_P5,     KC_P6,     KC_MPLY,
        KC_PSCR,   KC_P1,     KC_P2,     KC_P3,     KC_MPRV,
        KC_HOME,   KC_P0,     KC_ESC,    KC_PDOT,   KC_PENT
    ),
    [_LAYER_ONE] = LAYOUT(
        TO(2),     KC_NO,     KC_NO,     KC_NO,     KC_NO,
        KC_NO,     KC_NO,     KC_NO,     KC_NO,     KC_NO,
        KC_NO,     KC_NO,     KC_NO,     KC_NO,     KC_NO,
        KC_NO,     KC_NO,     KC_NO,     KC_NO,     KC_NO,
        KC_NO,     KC_NO,     KC_NO,     KC_NO,     KC_NO
    ),
    [_LAYER_TWO] = LAYOUT(
        TO(3),     KC_NO,     KC_NO,     KC_NO,     KC_NO,
        KC_NO,     KC_NO,     KC_NO,     KC_NO,     KC_NO,
        KC_NO,     KC_NO,     KC_NO,     KC_NO,     KC_NO,
        KC_NO,     KC_NO,     KC_NO,     KC_NO,     KC_NO,
        KC_NO,     KC_NO,     KC_NO,     KC_NO,     KC_NO
    ),
    [_LAYER_THREE] = LAYOUT(
        TO(0),     KC_NO,     KC_NO,     KC_NO,     KC_NO,
        KC_NO,     KC_NO,     KC_NO,     KC_NO,     KC_NO,
        KC_NO,     KC_NO,     KC_NO,     KC_NO,     KC_NO,
        KC_NO,     KC_NO,     KC_NO,     KC_NO,     KC_NO,
        KC_NO,     KC_NO,     KC_NO,     KC_NO,     KC_NO
    )
};

// WS2812 index for the LED under the top-left layer-switch key.
#define LAYER_LED 20

// Only the layer indicator LED is overridden; the rest of the strip stays under
// VIA's Lighting menu control.
const rgblight_segment_t PROGMEM layer_zero[] =
    RGBLIGHT_LAYER_SEGMENTS({LAYER_LED, 1, HSV_SPRINGGREEN});

const rgblight_segment_t PROGMEM layer_one[] =
    RGBLIGHT_LAYER_SEGMENTS({LAYER_LED, 1, HSV_YELLOW});

const rgblight_segment_t PROGMEM layer_two[] =
    RGBLIGHT_LAYER_SEGMENTS({LAYER_LED, 1, HSV_AZURE});

const rgblight_segment_t PROGMEM layer_three[] =
    RGBLIGHT_LAYER_SEGMENTS({LAYER_LED, 1, HSV_PINK});

const rgblight_segment_t *const PROGMEM my_rgb_layers[] =
    RGBLIGHT_LAYERS_LIST(layer_zero, layer_one, layer_two, layer_three);

void keyboard_post_init_user(void) { rgblight_layers = my_rgb_layers; }

layer_state_t layer_state_set_user(layer_state_t state) {
    // Keep the indicator LED color in sync with the active keymap layer.
    for (uint8_t i = 0; i < 4; i++) {
        rgblight_set_layer_state(i, layer_state_cmp(state, i));
    }
    return state;
}
