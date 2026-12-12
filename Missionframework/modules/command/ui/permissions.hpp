/*
    File: permissions.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Dialog to grant or deny player permissions.
*/

#define PERMISSIONS_W 180
#define PERMISSIONS_CONTENT_H 104
#define PERMISSIONS_X UI_CENTER_X(PERMISSIONS_W)
#define PERMISSIONS_Y UI_CENTER_Y(UI_TITLE + PERMISSIONS_CONTENT_H + UI_FOOTER)
#define PERMISSIONS_BODY_Y (PERMISSIONS_Y + UI_H(UI_TITLE))
#define PERMISSIONS_FOOTER_Y (PERMISSIONS_BODY_Y + UI_H(PERMISSIONS_CONTENT_H))

class liberation_permissions {
    idd = 5118;
    movingEnable = 0;

    class controlsBackground {
        class Title: KPLIB_ui_title {
            text = "$STR_PERMISSIONS_TITLE";
            x = PERMISSIONS_X;
            y = PERMISSIONS_Y;
            w = UI_W(PERMISSIONS_W);
            h = UI_H(UI_TITLE);
        };
        class Background: KPLIB_ui_background {
            x = PERMISSIONS_X;
            y = PERMISSIONS_BODY_Y;
            w = UI_W(PERMISSIONS_W);
            h = UI_H(PERMISSIONS_CONTENT_H);
        };
        class Footer: KPLIB_ui_footer {
            x = PERMISSIONS_X;
            y = PERMISSIONS_FOOTER_Y;
            w = UI_W(PERMISSIONS_W);
            h = UI_H(UI_FOOTER);
        };
    };

    class controls {
        class CloseCross: KPLIB_ui_buttonClose {
            x = PERMISSIONS_X + UI_W(PERMISSIONS_W - UI_TITLE);
            y = PERMISSIONS_Y;
            w = UI_W(UI_TITLE);
            h = UI_H(UI_TITLE);
        };
        class PermissionsControlGroup: KPLIB_ui_group {
            idc = 9969;
            x = PERMISSIONS_X + UI_W(UI_PAD);
            y = PERMISSIONS_BODY_Y + UI_H(UI_PAD);
            w = UI_W(PERMISSIONS_W - 2 * UI_PAD);
            h = UI_H(PERMISSIONS_CONTENT_H - 2 * UI_PAD);
        };
        class ButtonCancel: KPLIB_ui_button {
            idc = 752;
            text = "$STR_RECYCLING_CANCEL";
            action = "closeDialog 0";
            x = PERMISSIONS_X + UI_W(PERMISSIONS_W - 2 * (UI_BUTTON + UI_GAP));
            y = PERMISSIONS_FOOTER_Y + UI_H(UI_GAP);
            w = UI_W(UI_BUTTON);
            h = UI_H(UI_ROW);
        };
        class ButtonSave: KPLIB_ui_buttonPrimary {
            idc = 751;
            text = "$STR_SAVE_CHANGES";
            action = "[] call KPLIB_fnc_command_savePermissions";
            x = PERMISSIONS_X + UI_W(PERMISSIONS_W - UI_BUTTON - UI_GAP);
            y = PERMISSIONS_FOOTER_Y + UI_H(UI_GAP);
            w = UI_W(UI_BUTTON);
            h = UI_H(UI_ROW);
        };
    };
};
