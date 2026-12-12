/*
    File: halo.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Map dialog to pick a HALO jump position.
*/

#define HALO_W 180
#define HALO_CONTENT_H 110
#define HALO_X UI_CENTER_X(HALO_W)
#define HALO_Y UI_CENTER_Y(UI_TITLE + HALO_CONTENT_H + UI_FOOTER)
#define HALO_BODY_Y (HALO_Y + UI_H(UI_TITLE))
#define HALO_FOOTER_Y (HALO_BODY_Y + UI_H(HALO_CONTENT_H))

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
        class Footer: KPLIB_ui_footer {
            x = HALO_X;
            y = HALO_FOOTER_Y;
            w = UI_W(HALO_W);
            h = UI_H(UI_FOOTER);
        };
    };

    class controls {
        class CloseCross: KPLIB_ui_buttonClose {
            x = HALO_X + UI_W(HALO_W - UI_TITLE);
            y = HALO_Y;
            w = UI_W(UI_TITLE);
            h = UI_H(UI_TITLE);
        };
        class DeployMap: KPLIB_ui_map {
            idc = 251;
            x = HALO_X + UI_W(UI_PAD);
            y = HALO_BODY_Y + UI_H(UI_PAD);
            w = UI_W(HALO_W - 2 * UI_PAD);
            h = UI_H(HALO_CONTENT_H - 2 * UI_PAD);
        };
        class CancelButton: KPLIB_ui_button {
            text = "$STR_RECYCLING_CANCEL";
            action = "closeDialog 0";
            x = HALO_X + UI_W(HALO_W - 2 * (UI_BUTTON + UI_GAP));
            y = HALO_FOOTER_Y + UI_H(UI_GAP);
            w = UI_W(UI_BUTTON);
            h = UI_H(UI_ROW);
        };
        class JumpButton: KPLIB_ui_buttonPrimary {
            idc = 202;
            text = "$STR_HALO_PARAM";
            action = "[] call KPLIB_fnc_player_haloJump";
            x = HALO_X + UI_W(HALO_W - UI_BUTTON - UI_GAP);
            y = HALO_FOOTER_Y + UI_H(UI_GAP);
            w = UI_W(UI_BUTTON);
            h = UI_H(UI_ROW);
        };
    };
};
