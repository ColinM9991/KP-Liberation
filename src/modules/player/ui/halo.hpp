/*
    File: halo.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        HALO jump dialog to pick the drop point on the map.
*/

#define HALO_W 180
#define HALO_CONTENT_H 116
#define HALO_X UI_CENTER_X(HALO_W)
#define HALO_Y UI_CENTER_Y(UI_TITLE + HALO_CONTENT_H)
#define HALO_BODY_Y (HALO_Y + UI_H(UI_TITLE))
#define HALO_BODY_BOTTOM (HALO_BODY_Y + UI_H(HALO_CONTENT_H))

class liberation_halo {
    idd = 5203;
    movingEnable = 0;

    class controlsBackground {
        class Title: KPLIB_ui_title {
            text = "$STR_HALO_TITLE";
            x = HALO_X;
            y = HALO_Y;
            w = UI_W(HALO_W);
            h = UI_H(UI_TITLE);
        };
        class Background: KPLIB_ui_background {
            x = HALO_X;
            y = HALO_BODY_Y;
            w = UI_W(HALO_W);
            h = UI_H(HALO_CONTENT_H);
        };
    };

    class controls {
        class DeployMap: KPLIB_ui_map {
            idc = 251;
            x = HALO_X + UI_W(UI_PAD);
            y = HALO_BODY_Y + UI_H(UI_PAD);
            w = UI_W(HALO_W - 2 * UI_PAD);
            h = UI_H(HALO_CONTENT_H - 3 * UI_PAD - UI_BTN_H);
        };
        class Hint: KPLIB_ui_textMuted {
            idc = 203;
            text = "$STR_HALO_HINT";
            x = HALO_X + UI_W(UI_PAD);
            y = UI_BTN_Y(HALO_BODY_BOTTOM);
            w = UI_W(HALO_W - 2 * UI_BTN_W - UI_GAP - 3 * UI_PAD);
            h = UI_H(UI_BTN_H);
        };
        class CancelButton: KPLIB_ui_button {
            text = "$STR_RECYCLING_CANCEL";
            action = "closeDialog 0";
            x = UI_BTN_X(HALO_X, HALO_W, 1);
            y = UI_BTN_Y(HALO_BODY_BOTTOM);
            w = UI_W(UI_BTN_W);
            h = UI_H(UI_BTN_H);
        };
        class JumpButton: KPLIB_ui_buttonPrimary {
            idc = 202;
            text = "$STR_HALO_PARAM";
            action = "[] call KPLIB_fnc_player_haloJump";
            x = UI_BTN_X(HALO_X, HALO_W, 0);
            y = UI_BTN_Y(HALO_BODY_BOTTOM);
            w = UI_W(UI_BTN_W);
            h = UI_H(UI_BTN_H);
        };
    };
};
