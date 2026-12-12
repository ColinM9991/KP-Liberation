/*
    File: recycle.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Confirmation dialog showing the resources gained from recycling an object.
*/

#define RECYCLE_W 96
#define RECYCLE_CONTENT_H 20
#define RECYCLE_X UI_CENTER_X(RECYCLE_W)
#define RECYCLE_Y UI_CENTER_Y(UI_TITLE + RECYCLE_CONTENT_H + UI_FOOTER)
#define RECYCLE_BODY_Y (RECYCLE_Y + UI_H(UI_TITLE))
#define RECYCLE_FOOTER_Y (RECYCLE_BODY_Y + UI_H(RECYCLE_CONTENT_H))
#define RECYCLE_COLUMN_W 30
#define RECYCLE_COLUMN_X(INDEX) (RECYCLE_X + UI_W(3 + (INDEX) * RECYCLE_COLUMN_W))
#define RECYCLE_VALUE_Y (RECYCLE_BODY_Y + UI_H(11))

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
        class Footer: KPLIB_ui_footer {
            x = RECYCLE_X;
            y = RECYCLE_FOOTER_Y;
            w = UI_W(RECYCLE_W);
            h = UI_H(UI_FOOTER);
        };
    };

    class controls {
        class CloseCross: KPLIB_ui_buttonClose {
            x = RECYCLE_X + UI_W(RECYCLE_W - UI_TITLE);
            y = RECYCLE_Y;
            w = UI_W(UI_TITLE);
            h = UI_H(UI_TITLE);
        };
        class Infotext: KPLIB_ui_textCenter {
            idc = 134;
            x = RECYCLE_X + UI_W(UI_PAD);
            y = RECYCLE_BODY_Y + UI_H(3);
            w = UI_W(RECYCLE_W - 2 * UI_PAD);
            h = UI_H(UI_ROW);
        };
        class ManpowerImage: KPLIB_ui_picture {
            text = UI_ICON_SUPPLIES;
            colorText[] = UI_COLOR_SUPPLIES;
            x = RECYCLE_COLUMN_X(0);
            y = RECYCLE_VALUE_Y;
            w = UI_W(6);
            h = UI_H(6);
        };
        class AmmoImage: ManpowerImage {
            text = UI_ICON_AMMO;
            colorText[] = UI_COLOR_AMMO;
            x = RECYCLE_COLUMN_X(1);
        };
        class FuelImage: ManpowerImage {
            text = UI_ICON_FUEL;
            colorText[] = UI_COLOR_FUEL;
            x = RECYCLE_COLUMN_X(2);
        };
        class LabelManpower: KPLIB_ui_textNumber {
            idc = 131;
            style = ST_LEFT;
            colorText[] = UI_COLOR_SUPPLIES;
            x = RECYCLE_COLUMN_X(0) + UI_W(7);
            y = RECYCLE_VALUE_Y;
            w = UI_W(RECYCLE_COLUMN_W - 8);
            h = UI_H(6);
        };
        class LabelAmmo: LabelManpower {
            idc = 132;
            colorText[] = UI_COLOR_AMMO;
            x = RECYCLE_COLUMN_X(1) + UI_W(7);
        };
        class LabelFuel: LabelManpower {
            idc = 133;
            colorText[] = UI_COLOR_FUEL;
            x = RECYCLE_COLUMN_X(2) + UI_W(7);
        };
        class CancelButton: KPLIB_ui_button {
            idc = 121;
            text = "$STR_RECYCLING_CANCEL";
            action = "closeDialog 0";
            x = RECYCLE_X + UI_W(RECYCLE_W - 2 * (UI_BUTTON + UI_GAP));
            y = RECYCLE_FOOTER_Y + UI_H(UI_GAP);
            w = UI_W(UI_BUTTON);
            h = UI_H(UI_ROW);
        };
        class RecycleButton: KPLIB_ui_buttonPrimary {
            idc = 120;
            text = "$STR_RECYCLING_PROCEED";
            action = "[] call KPLIB_fnc_logistics_confirmRecycle";
            x = RECYCLE_X + UI_W(RECYCLE_W - UI_BUTTON - UI_GAP);
            y = RECYCLE_FOOTER_Y + UI_H(UI_GAP);
            w = UI_W(UI_BUTTON);
            h = UI_H(UI_ROW);
        };
    };
};
