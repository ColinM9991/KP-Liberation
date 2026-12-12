/*
    File: admin.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Admin dialog to export the campaign save to the profile and import it back on any server.
*/

#include "defines.hpp"

#define SAVE_ADMIN_W 110
#define SAVE_ADMIN_CONTENT_H 42
#define SAVE_ADMIN_X UI_CENTER_X(SAVE_ADMIN_W)
#define SAVE_ADMIN_Y UI_CENTER_Y(UI_TITLE + SAVE_ADMIN_CONTENT_H)
#define SAVE_ADMIN_BODY_Y (SAVE_ADMIN_Y + UI_H(UI_TITLE))
#define SAVE_ADMIN_BODY_BOTTOM (SAVE_ADMIN_BODY_Y + UI_H(SAVE_ADMIN_CONTENT_H))
#define SAVE_ADMIN_BUTTON_W ((SAVE_ADMIN_W - 2 * UI_PAD - 2 * UI_GAP) / 3)
#define SAVE_ADMIN_BUTTON_X(INDEX) (SAVE_ADMIN_X + UI_W(UI_PAD + (INDEX) * (SAVE_ADMIN_BUTTON_W + UI_GAP)))

class KPLIB_persistence_admin {
    idd = PERSISTENCE_ADMIN_IDD;
    movingEnable = 0;

    class controlsBackground {
        class Title: KPLIB_ui_title {
            text = "$STR_PERSISTENCE_ADMIN_TITLE";
            x = SAVE_ADMIN_X;
            y = SAVE_ADMIN_Y;
            w = UI_W(SAVE_ADMIN_W);
            h = UI_H(UI_TITLE);
        };
        class Background: KPLIB_ui_background {
            x = SAVE_ADMIN_X;
            y = SAVE_ADMIN_BODY_Y;
            w = UI_W(SAVE_ADMIN_W);
            h = UI_H(SAVE_ADMIN_CONTENT_H);
        };
        class Infotext: KPLIB_ui_textMuted {
            text = "$STR_PERSISTENCE_ADMIN_INFO";
            style = ST_MULTI + ST_NO_RECT;
            x = SAVE_ADMIN_X + UI_W(UI_PAD);
            y = SAVE_ADMIN_BODY_Y + UI_H(12);
            w = UI_W(SAVE_ADMIN_W - 2 * UI_PAD);
            h = UI_H(16);
        };
    };

    class controls {
        class CloseCross: KPLIB_ui_buttonClose {
            x = SAVE_ADMIN_X + UI_W(SAVE_ADMIN_W - UI_TITLE);
            y = SAVE_ADMIN_Y;
            w = UI_W(UI_TITLE);
            h = UI_H(UI_TITLE);
        };
        class ExportInfo: KPLIB_ui_textName {
            idc = PERSISTENCE_ADMIN_INFO_IDC;
            x = SAVE_ADMIN_X + UI_W(UI_PAD);
            y = SAVE_ADMIN_BODY_Y + UI_H(UI_PAD);
            w = UI_W(SAVE_ADMIN_W - 2 * UI_PAD);
            h = UI_H(7);
        };
        class CloseButton: KPLIB_ui_button {
            text = "$STR_RECYCLING_CANCEL";
            action = "closeDialog 0";
            x = SAVE_ADMIN_BUTTON_X(0);
            y = UI_BTN_Y(SAVE_ADMIN_BODY_BOTTOM);
            w = UI_W(SAVE_ADMIN_BUTTON_W);
            h = UI_H(UI_BTN_H);
        };
        class ImportButton: KPLIB_ui_button {
            text = "$STR_PERSISTENCE_ADMIN_IMPORT";
            action = "[] call KPLIB_fnc_persistence_requestImport";
            x = SAVE_ADMIN_BUTTON_X(1);
            y = UI_BTN_Y(SAVE_ADMIN_BODY_BOTTOM);
            w = UI_W(SAVE_ADMIN_BUTTON_W);
            h = UI_H(UI_BTN_H);
        };
        class ExportButton: KPLIB_ui_buttonPrimary {
            default = 0;
            text = "$STR_PERSISTENCE_ADMIN_EXPORT";
            action = "['KPLIB_persistence_event_exportRequested', [player]] call CBA_fnc_serverEvent";
            x = SAVE_ADMIN_BUTTON_X(2);
            y = UI_BTN_Y(SAVE_ADMIN_BODY_BOTTOM);
            w = UI_W(SAVE_ADMIN_BUTTON_W);
            h = UI_H(UI_BTN_H);
        };
    };
};
