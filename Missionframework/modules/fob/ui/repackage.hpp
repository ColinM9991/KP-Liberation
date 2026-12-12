/*
    File: repackage.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Dialog to repackage a FOB into a box or a truck.
*/

#define REPACKAGE_W 96
#define REPACKAGE_CONTENT_H 12
#define REPACKAGE_X UI_CENTER_X(REPACKAGE_W)
#define REPACKAGE_Y UI_CENTER_Y(UI_TITLE + REPACKAGE_CONTENT_H + UI_FOOTER)
#define REPACKAGE_BODY_Y (REPACKAGE_Y + UI_H(UI_TITLE))
#define REPACKAGE_FOOTER_Y (REPACKAGE_BODY_Y + UI_H(REPACKAGE_CONTENT_H))
#define REPACKAGE_BUTTON_W 28
#define REPACKAGE_BUTTON_X(INDEX) (REPACKAGE_X + UI_W(REPACKAGE_W - (3 - (INDEX)) * (REPACKAGE_BUTTON_W + UI_GAP)))

class liberation_repackage_fob {
    idd = 5755;
    movingEnable = 0;

    class controlsBackground {
        class Title: KPLIB_ui_title {
            text = "$STR_FOB_REPACKAGE_TITLE";
            x = REPACKAGE_X;
            y = REPACKAGE_Y;
            w = UI_W(REPACKAGE_W);
            h = UI_H(UI_TITLE);
        };
        class Background: KPLIB_ui_background {
            x = REPACKAGE_X;
            y = REPACKAGE_BODY_Y;
            w = UI_W(REPACKAGE_W);
            h = UI_H(REPACKAGE_CONTENT_H);
        };
        class Footer: KPLIB_ui_footer {
            x = REPACKAGE_X;
            y = REPACKAGE_FOOTER_Y;
            w = UI_W(REPACKAGE_W);
            h = UI_H(UI_FOOTER);
        };
        class Infotext: KPLIB_ui_textCenter {
            text = "$STR_FOB_REPACKAGE_CONFIRM";
            x = REPACKAGE_X + UI_W(UI_PAD);
            y = REPACKAGE_BODY_Y + UI_H(3.5);
            w = UI_W(REPACKAGE_W - 2 * UI_PAD);
            h = UI_H(UI_ROW);
        };
    };

    class controls {
        class CloseCross: KPLIB_ui_buttonClose {
            x = REPACKAGE_X + UI_W(REPACKAGE_W - UI_TITLE);
            y = REPACKAGE_Y;
            w = UI_W(UI_TITLE);
            h = UI_H(UI_TITLE);
        };
        class CancelButton: KPLIB_ui_button {
            idc = 121;
            text = "$STR_RECYCLING_CANCEL";
            action = "closeDialog 0";
            x = REPACKAGE_BUTTON_X(0);
            y = REPACKAGE_FOOTER_Y + UI_H(UI_GAP);
            w = UI_W(REPACKAGE_BUTTON_W);
            h = UI_H(UI_ROW);
        };
        class BoxButton: KPLIB_ui_buttonPrimary {
            idc = 120;
            default = 0;
            text = "$STR_FOBBOX";
            action = "[false] call KPLIB_fnc_fob_requestRepackage";
            x = REPACKAGE_BUTTON_X(1);
            y = REPACKAGE_FOOTER_Y + UI_H(UI_GAP);
            w = UI_W(REPACKAGE_BUTTON_W);
            h = UI_H(UI_ROW);
        };
        class TruckButton: BoxButton {
            idc = 122;
            text = "$STR_FOBTRUCK";
            action = "[true] call KPLIB_fnc_fob_requestRepackage";
            x = REPACKAGE_BUTTON_X(2);
        };
    };
};
