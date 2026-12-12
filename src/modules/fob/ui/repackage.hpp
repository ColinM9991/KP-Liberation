/*
    File: repackage.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Confirmation dialog for packing a FOB back into a container or a truck.
*/

#define REPACKAGE_W 100
#define REPACKAGE_CONTENT_H 40
#define REPACKAGE_X UI_CENTER_X(REPACKAGE_W)
#define REPACKAGE_Y UI_CENTER_Y(UI_TITLE + REPACKAGE_CONTENT_H)
#define REPACKAGE_BODY_Y (REPACKAGE_Y + UI_H(UI_TITLE))
#define REPACKAGE_BODY_BOTTOM (REPACKAGE_BODY_Y + UI_H(REPACKAGE_CONTENT_H))
#define REPACKAGE_BUTTON_W ((REPACKAGE_W - 2 * UI_PAD - 2 * UI_GAP) / 3)
#define REPACKAGE_BUTTON_X(INDEX) (REPACKAGE_X + UI_W(UI_PAD + (INDEX) * (REPACKAGE_BUTTON_W + UI_GAP)))

class liberation_repackage_fob {
    idd = 5755;
    movingEnable = 0;
    onLoad = "((_this select 0) displayCtrl 123) ctrlSetText (player getVariable ['KPLIB_fobName', '']);";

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
        class Infotext: KPLIB_ui_textMuted {
            text = "$STR_FOB_REPACKAGE_CONFIRM";
            style = ST_MULTI + ST_NO_RECT;
            x = REPACKAGE_X + UI_W(UI_PAD);
            y = REPACKAGE_BODY_Y + UI_H(10);
            w = UI_W(REPACKAGE_W - 2 * UI_PAD);
            h = UI_H(19);
        };
    };

    class controls {
        class FobName: KPLIB_ui_textName {
            idc = 123;
            x = REPACKAGE_X + UI_W(UI_PAD);
            y = REPACKAGE_BODY_Y + UI_H(UI_PAD);
            w = UI_W(REPACKAGE_W - 2 * UI_PAD);
            h = UI_H(7);
        };
        class CancelButton: KPLIB_ui_button {
            idc = 121;
            text = "$STR_RECYCLING_CANCEL";
            action = "closeDialog 0";
            x = REPACKAGE_BUTTON_X(0);
            y = UI_BTN_Y(REPACKAGE_BODY_BOTTOM);
            w = UI_W(REPACKAGE_BUTTON_W);
            h = UI_H(UI_BTN_H);
        };
        class BoxButton: KPLIB_ui_buttonPrimary {
            idc = 120;
            default = 0;
            text = "$STR_FOB_REPACKAGE_BOX";
            action = "[false] call KPLIB_fnc_fob_requestRepackage";
            x = REPACKAGE_BUTTON_X(1);
            y = UI_BTN_Y(REPACKAGE_BODY_BOTTOM);
            w = UI_W(REPACKAGE_BUTTON_W);
            h = UI_H(UI_BTN_H);
        };
        class TruckButton: BoxButton {
            idc = 122;
            text = "$STR_FOB_REPACKAGE_TRUCK";
            action = "[true] call KPLIB_fnc_fob_requestRepackage";
            x = REPACKAGE_BUTTON_X(2);
        };
    };
};
