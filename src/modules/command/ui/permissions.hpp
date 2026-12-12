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
#define PERMISSIONS_HEADER_X(INDEX) (PERMISSIONS_INNER_X + UI_W(52 + (INDEX) * 16))
#define PERMISSIONS_SEARCH_W 70
#define PERMISSIONS_LIST_Y 15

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
            text = "$STR_PERMISSIONS_PLAYER";
            x = PERMISSIONS_INNER_X;
            y = PERMISSIONS_AT(9);
            w = UI_W(50);
            h = UI_H(UI_ROW);
        };
        class Header0: KPLIB_ui_textSmall {
            text = "$STR_PERMISSIONS_HEADER_LIGHT";
            tooltip = "$STR_PERMISSIONS_TOOLTIP_LIGHT";
            style = ST_CENTER;
            x = PERMISSIONS_HEADER_X(0);
            y = PERMISSIONS_AT(9);
            w = UI_W(16);
            h = UI_H(UI_ROW);
        };
        class Header1: KPLIB_ui_textSmall {
            text = "$STR_PERMISSIONS_HEADER_ARMORED";
            tooltip = "$STR_PERMISSIONS_TOOLTIP_ARMORED";
            style = ST_CENTER;
            x = PERMISSIONS_HEADER_X(1);
            y = PERMISSIONS_AT(9);
            w = UI_W(16);
            h = UI_H(UI_ROW);
        };
        class Header2: KPLIB_ui_textSmall {
            text = "$STR_PERMISSIONS_HEADER_AIR";
            tooltip = "$STR_PERMISSIONS_TOOLTIP_AIR";
            style = ST_CENTER;
            x = PERMISSIONS_HEADER_X(2);
            y = PERMISSIONS_AT(9);
            w = UI_W(16);
            h = UI_H(UI_ROW);
        };
        class Header3: KPLIB_ui_textSmall {
            text = "$STR_PERMISSIONS_HEADER_CONSTRUCTION";
            tooltip = "$STR_PERMISSIONS_TOOLTIP_CONSTRUCTION";
            style = ST_CENTER;
            x = PERMISSIONS_HEADER_X(3);
            y = PERMISSIONS_AT(9);
            w = UI_W(16);
            h = UI_H(UI_ROW);
        };
        class Header4: KPLIB_ui_textSmall {
            text = "$STR_PERMISSIONS_HEADER_RECYCLING";
            tooltip = "$STR_PERMISSIONS_TOOLTIP_RECYCLING";
            style = ST_CENTER;
            x = PERMISSIONS_HEADER_X(4);
            y = PERMISSIONS_AT(9);
            w = UI_W(16);
            h = UI_H(UI_ROW);
        };
        class Header5: KPLIB_ui_textSmall {
            text = "$STR_PERMISSIONS_HEADER_MISC";
            tooltip = "$STR_PERMISSIONS_TOOLTIP_MISC";
            style = ST_CENTER;
            x = PERMISSIONS_HEADER_X(5);
            y = PERMISSIONS_AT(9);
            w = UI_W(16);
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
