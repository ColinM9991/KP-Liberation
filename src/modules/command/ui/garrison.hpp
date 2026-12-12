/*
    File: garrison.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Dialog to hand AI over to the garrison of a held sector and to take it back.
*/

#define GARRISON_W 110
#define GARRISON_CONTENT_H 80
#define GARRISON_X UI_CENTER_X(GARRISON_W)
#define GARRISON_Y UI_CENTER_Y(UI_TITLE + GARRISON_CONTENT_H)
#define GARRISON_BODY_Y (GARRISON_Y + UI_H(UI_TITLE))
#define GARRISON_BODY_BOTTOM (GARRISON_BODY_Y + UI_H(GARRISON_CONTENT_H))
#define GARRISON_INNER_X (GARRISON_X + UI_W(UI_PAD))
#define GARRISON_INNER_W (GARRISON_W - 2 * UI_PAD)
#define GARRISON_BUTTON_W ((GARRISON_W - 2 * UI_PAD - 2 * UI_GAP) / 3)
#define GARRISON_BUTTON_X(INDEX) (GARRISON_X + UI_W(UI_PAD + (INDEX) * (GARRISON_BUTTON_W + UI_GAP)))

class KPLIB_command_garrison {
    idd = 5762;
    movingEnable = 0;

    class controlsBackground {
        class Title: KPLIB_ui_title {
            text = "$STR_GARRISON_TITLE";
            x = GARRISON_X;
            y = GARRISON_Y;
            w = UI_W(GARRISON_W);
            h = UI_H(UI_TITLE);
        };
        class Background: KPLIB_ui_background {
            x = GARRISON_X;
            y = GARRISON_BODY_Y;
            w = UI_W(GARRISON_W);
            h = UI_H(GARRISON_CONTENT_H);
        };
        class ListLabel: KPLIB_ui_textSmall {
            text = "$STR_GARRISON_AVAILABLE";
            x = GARRISON_INNER_X;
            y = GARRISON_BODY_Y + UI_H(29);
            w = UI_W(GARRISON_INNER_W);
            h = UI_H(UI_ROW);
        };
    };

    class controls {
        class CloseCross: KPLIB_ui_buttonClose {
            x = GARRISON_X + UI_W(GARRISON_W - UI_TITLE);
            y = GARRISON_Y;
            w = UI_W(UI_TITLE);
            h = UI_H(UI_TITLE);
        };
        class SectorName: KPLIB_ui_textName {
            idc = 5763;
            x = GARRISON_INNER_X;
            y = GARRISON_BODY_Y + UI_H(UI_PAD);
            w = UI_W(GARRISON_INNER_W);
            h = UI_H(7);
        };
        class Info: KPLIB_ui_structuredText {
            idc = 5764;
            x = GARRISON_INNER_X;
            y = GARRISON_BODY_Y + UI_H(11);
            w = UI_W(GARRISON_INNER_W);
            h = UI_H(17);
        };
        class Candidates: KPLIB_ui_listbox {
            idc = 5765;
            x = GARRISON_INNER_X;
            y = GARRISON_BODY_Y + UI_H(35);
            w = UI_W(GARRISON_INNER_W);
            h = UI_H(GARRISON_CONTENT_H - 37 - 2 * UI_PAD - UI_BTN_H);
        };
        class CloseButton: KPLIB_ui_button {
            text = "$STR_RECYCLING_CANCEL";
            action = "closeDialog 0";
            x = GARRISON_BUTTON_X(0);
            y = UI_BTN_Y(GARRISON_BODY_BOTTOM);
            w = UI_W(GARRISON_BUTTON_W);
            h = UI_H(UI_BTN_H);
        };
        class ReleaseButton: KPLIB_ui_button {
            idc = 5767;
            text = "$STR_GARRISON_RELEASE";
            tooltip = "$STR_GARRISON_TOOLTIP_RELEASE";
            action = "['KPLIB_command_event_garrisonReleaseRequested', [player, player getVariable ['KPLIB_command_garrisonSector', '']]] call CBA_fnc_serverEvent";
            x = GARRISON_BUTTON_X(1);
            y = UI_BTN_Y(GARRISON_BODY_BOTTOM);
            w = UI_W(GARRISON_BUTTON_W);
            h = UI_H(UI_BTN_H);
        };
        class AssignButton: KPLIB_ui_buttonPrimary {
            idc = 5766;
            default = 0;
            text = "$STR_GARRISON_ASSIGN";
            tooltip = "$STR_GARRISON_TOOLTIP_ASSIGN";
            action = "[] call KPLIB_fnc_command_requestGarrisonAssign";
            x = GARRISON_BUTTON_X(2);
            y = UI_BTN_Y(GARRISON_BODY_BOTTOM);
            w = UI_W(GARRISON_BUTTON_W);
            h = UI_H(UI_BTN_H);
        };
    };
};
