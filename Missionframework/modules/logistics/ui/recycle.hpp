/*
    File: recycle.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Confirmation dialog for recycling an object, showing the resources it returns.
*/

#define RECYCLE_W 100
#define RECYCLE_CONTENT_H 44
#define RECYCLE_X UI_CENTER_X(RECYCLE_W)
#define RECYCLE_Y UI_CENTER_Y(UI_TITLE + RECYCLE_CONTENT_H)
#define RECYCLE_BODY_Y (RECYCLE_Y + UI_H(UI_TITLE))
#define RECYCLE_BODY_BOTTOM (RECYCLE_BODY_Y + UI_H(RECYCLE_CONTENT_H))
#define RECYCLE_AT(N) (RECYCLE_BODY_Y + UI_H(N))
#define RECYCLE_CHIP_W ((RECYCLE_W - 2 * UI_PAD - 2 * UI_GAP) / 3)
#define RECYCLE_CHIP_X(INDEX) (RECYCLE_X + UI_W(UI_PAD + (INDEX) * (RECYCLE_CHIP_W + UI_GAP)))

class liberation_recycle {
    idd = 5751;
    movingEnable = 0;

    class controlsBackground {
        class Title: KPLIB_ui_title {
            text = "$STR_RECYCLING";
            x = RECYCLE_X;
            y = RECYCLE_Y;
            w = UI_W(RECYCLE_W);
            h = UI_H(UI_TITLE);
        };
        class Background: KPLIB_ui_background {
            x = RECYCLE_X;
            y = RECYCLE_BODY_Y;
            w = UI_W(RECYCLE_W);
            h = UI_H(RECYCLE_CONTENT_H);
        };
        class YieldLabel: KPLIB_ui_textMuted {
            text = "$STR_RECYCLING_GETBACK";
            x = RECYCLE_X + UI_W(UI_PAD);
            y = RECYCLE_AT(10);
            w = UI_W(RECYCLE_W - 2 * UI_PAD);
            h = UI_H(UI_ROW);
        };
        class ManpowerChip: KPLIB_ui_panel {
            x = RECYCLE_CHIP_X(0);
            y = RECYCLE_AT(16);
            w = UI_W(RECYCLE_CHIP_W);
            h = UI_H(9);
        };
        class ManpowerImage: KPLIB_ui_picture {
            text = UI_ICON_SUPPLIES;
            colorText[] = UI_COLOR_SUPPLIES;
            x = RECYCLE_CHIP_X(0) + UI_W(UI_PAD);
            y = RECYCLE_AT(18);
            w = UI_W(UI_ROW);
            h = UI_H(UI_ROW);
        };
        class AmmoChip: KPLIB_ui_panel {
            x = RECYCLE_CHIP_X(1);
            y = RECYCLE_AT(16);
            w = UI_W(RECYCLE_CHIP_W);
            h = UI_H(9);
        };
        class AmmoImage: KPLIB_ui_picture {
            text = UI_ICON_AMMO;
            colorText[] = UI_COLOR_AMMO;
            x = RECYCLE_CHIP_X(1) + UI_W(UI_PAD);
            y = RECYCLE_AT(18);
            w = UI_W(UI_ROW);
            h = UI_H(UI_ROW);
        };
        class FuelChip: KPLIB_ui_panel {
            x = RECYCLE_CHIP_X(2);
            y = RECYCLE_AT(16);
            w = UI_W(RECYCLE_CHIP_W);
            h = UI_H(9);
        };
        class FuelImage: KPLIB_ui_picture {
            text = UI_ICON_FUEL;
            colorText[] = UI_COLOR_FUEL;
            x = RECYCLE_CHIP_X(2) + UI_W(UI_PAD);
            y = RECYCLE_AT(18);
            w = UI_W(UI_ROW);
            h = UI_H(UI_ROW);
        };
    };

    class controls {
        class Infotext: KPLIB_ui_textName {
            idc = 134;
            x = RECYCLE_X + UI_W(UI_PAD);
            y = RECYCLE_AT(UI_PAD);
            w = UI_W(RECYCLE_W - 2 * UI_PAD);
            h = UI_H(7);
        };
        class LabelManpower: KPLIB_ui_textNumber {
            idc = 131;
            colorText[] = UI_COLOR_SUPPLIES;
            x = RECYCLE_CHIP_X(0) + UI_W(UI_PAD + UI_ROW);
            y = RECYCLE_AT(18);
            w = UI_W(RECYCLE_CHIP_W - 2 * UI_PAD - UI_ROW);
            h = UI_H(UI_ROW);
        };
        class LabelAmmo: KPLIB_ui_textNumber {
            idc = 132;
            colorText[] = UI_COLOR_AMMO;
            x = RECYCLE_CHIP_X(1) + UI_W(UI_PAD + UI_ROW);
            y = RECYCLE_AT(18);
            w = UI_W(RECYCLE_CHIP_W - 2 * UI_PAD - UI_ROW);
            h = UI_H(UI_ROW);
        };
        class LabelFuel: KPLIB_ui_textNumber {
            idc = 133;
            colorText[] = UI_COLOR_FUEL;
            x = RECYCLE_CHIP_X(2) + UI_W(UI_PAD + UI_ROW);
            y = RECYCLE_AT(18);
            w = UI_W(RECYCLE_CHIP_W - 2 * UI_PAD - UI_ROW);
            h = UI_H(UI_ROW);
        };
        class CancelButton: KPLIB_ui_button {
            idc = 121;
            text = "$STR_RECYCLING_CANCEL";
            action = "closeDialog 0";
            x = UI_BTN_X(RECYCLE_X, RECYCLE_W, 1);
            y = UI_BTN_Y(RECYCLE_BODY_BOTTOM);
            w = UI_W(UI_BTN_W);
            h = UI_H(UI_BTN_H);
        };
        class RecycleButton: KPLIB_ui_buttonPrimary {
            idc = 120;
            text = "$STR_RECYCLING_PROCEED";
            action = "[] call KPLIB_fnc_logistics_confirmRecycle";
            x = UI_BTN_X(RECYCLE_X, RECYCLE_W, 0);
            y = UI_BTN_Y(RECYCLE_BODY_BOTTOM);
            w = UI_W(UI_BTN_W);
            h = UI_H(UI_BTN_H);
        };
    };
};
