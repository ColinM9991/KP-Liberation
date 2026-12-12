/*
    File: permissions.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Dialog to grant or deny the permissions of every player.
*/

#define PERMISSIONS_W 180
#define PERMISSIONS_CONTENT_H 110
#define PERMISSIONS_X UI_CENTER_X(PERMISSIONS_W)
#define PERMISSIONS_Y UI_CENTER_Y(UI_TITLE + PERMISSIONS_CONTENT_H)
#define PERMISSIONS_BODY_Y (PERMISSIONS_Y + UI_H(UI_TITLE))
#define PERMISSIONS_BODY_BOTTOM (PERMISSIONS_BODY_Y + UI_H(PERMISSIONS_CONTENT_H))
#define PERMISSIONS_AT(N) (PERMISSIONS_BODY_Y + UI_H(N))
#define PERMISSIONS_INNER_X (PERMISSIONS_X + UI_W(UI_PAD))
#define PERMISSIONS_INNER_W (PERMISSIONS_W - 2 * UI_PAD)
#define PERMISSIONS_SEARCH_W 70
#define PERMISSIONS_LIST_Y 15

class KPLIB_command_permissionHeader: KPLIB_ui_textSmall {
    style = ST_CENTER;
};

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
        class SearchPanel: KPLIB_ui_panel {
            x = PERMISSIONS_INNER_X;
            y = PERMISSIONS_AT(UI_PAD);
            w = UI_W(PERMISSIONS_SEARCH_W);
            h = UI_H(UI_ROW);
        };
        class SearchPlaceholder: KPLIB_ui_placeholder {
            idc = 9972;
            text = "$STR_UI_SEARCH";
            x = PERMISSIONS_INNER_X;
            y = PERMISSIONS_AT(UI_PAD);
            w = UI_W(PERMISSIONS_SEARCH_W);
            h = UI_H(UI_ROW);
        };
        class OnlineLabel: KPLIB_ui_text {
            text = "$STR_PERMISSIONS_ONLINE";
            x = PERMISSIONS_INNER_X + UI_W(PERMISSIONS_SEARCH_W + UI_PAD + UI_ROW);
            y = PERMISSIONS_AT(UI_PAD);
            w = UI_W(40);
            h = UI_H(UI_ROW);
        };
        class HeaderLine: KPLIB_ui_line {
            x = PERMISSIONS_INNER_X;
            y = PERMISSIONS_AT(PERMISSIONS_LIST_Y - 0.4);
            w = UI_W(PERMISSIONS_INNER_W);
            h = UI_H(0.2);
        };
        class HeaderPlayer: KPLIB_ui_textSmall {
            idc = 9973;
            text = "$STR_PERMISSIONS_PLAYER";
            x = PERMISSIONS_INNER_X;
            y = PERMISSIONS_AT(9);
            w = UI_W(50);
            h = UI_H(UI_ROW);
        };
    };

    class controls {
        class CloseCross: KPLIB_ui_buttonClose {
            x = PERMISSIONS_X + UI_W(PERMISSIONS_W - UI_TITLE);
            y = PERMISSIONS_Y;
            w = UI_W(UI_TITLE);
            h = UI_H(UI_TITLE);
        };
        class Search: KPLIB_ui_search {
            idc = 9971;
            x = PERMISSIONS_INNER_X;
            y = PERMISSIONS_AT(UI_PAD);
            w = UI_W(PERMISSIONS_SEARCH_W);
            h = UI_H(UI_ROW);
        };
        class OnlineOnly: KPLIB_ui_checkbox {
            idc = 9970;
            x = PERMISSIONS_INNER_X + UI_W(PERMISSIONS_SEARCH_W + UI_PAD);
            y = PERMISSIONS_AT(UI_PAD);
            w = UI_W(UI_ROW);
            h = UI_H(UI_ROW);
        };
        class PermissionsControlGroup: KPLIB_ui_group {
            idc = 9969;
            x = PERMISSIONS_INNER_X;
            y = PERMISSIONS_AT(PERMISSIONS_LIST_Y);
            w = UI_W(PERMISSIONS_INNER_W);
            h = UI_H(PERMISSIONS_CONTENT_H - PERMISSIONS_LIST_Y - 2 * UI_PAD - UI_BTN_H);
        };
        class ButtonCancel: KPLIB_ui_button {
            idc = 752;
            text = "$STR_RECYCLING_CANCEL";
            action = "closeDialog 0";
            x = UI_BTN_X(PERMISSIONS_X, PERMISSIONS_W, 1);
            y = UI_BTN_Y(PERMISSIONS_BODY_BOTTOM);
            w = UI_W(UI_BTN_W);
            h = UI_H(UI_BTN_H);
        };
        class ButtonReset: KPLIB_ui_button {
            text = "$STR_PERMISSIONS_RESET";
            tooltip = "$STR_PERMISSIONS_TOOLTIP_RESET";
            action = "[] call KPLIB_fnc_command_resetPermissions";
            x = UI_BTN_X(PERMISSIONS_X, PERMISSIONS_W, 2);
            y = UI_BTN_Y(PERMISSIONS_BODY_BOTTOM);
            w = UI_W(UI_BTN_W);
            h = UI_H(UI_BTN_H);
        };
        class ButtonImport: KPLIB_ui_button {
            text = "$STR_PERMISSIONS_IMPORT";
            tooltip = "$STR_PERMISSIONS_TOOLTIP_IMPORT";
            action = "[] call KPLIB_fnc_command_importPermissions";
            x = UI_BTN_X(PERMISSIONS_X, PERMISSIONS_W, 3);
            y = UI_BTN_Y(PERMISSIONS_BODY_BOTTOM);
            w = UI_W(UI_BTN_W);
            h = UI_H(UI_BTN_H);
        };
        class ButtonExport: KPLIB_ui_button {
            text = "$STR_PERMISSIONS_EXPORT";
            tooltip = "$STR_PERMISSIONS_TOOLTIP_EXPORT";
            action = "[] call KPLIB_fnc_command_exportPermissions";
            x = UI_BTN_X(PERMISSIONS_X, PERMISSIONS_W, 4);
            y = UI_BTN_Y(PERMISSIONS_BODY_BOTTOM);
            w = UI_W(UI_BTN_W);
            h = UI_H(UI_BTN_H);
        };
        class ButtonSave: KPLIB_ui_buttonPrimary {
            idc = 751;
            text = "$STR_SAVE_CHANGES";
            action = "[] call KPLIB_fnc_command_savePermissions";
            x = UI_BTN_X(PERMISSIONS_X, PERMISSIONS_W, 0);
            y = UI_BTN_Y(PERMISSIONS_BODY_BOTTOM);
            w = UI_W(UI_BTN_W);
            h = UI_H(UI_BTN_H);
        };
    };
};
