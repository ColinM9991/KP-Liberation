/*
    File: arsenal.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Loadout dialog to load saved loadouts, open the arsenal and copy another player's loadout.
*/

#define ARSENAL_W 80
#define ARSENAL_CONTENT_H 122
#define ARSENAL_X (safeZoneX + UI_W(16))
#define ARSENAL_Y UI_CENTER_Y(UI_TITLE + ARSENAL_CONTENT_H)
#define ARSENAL_BODY_Y (ARSENAL_Y + UI_H(UI_TITLE))
#define ARSENAL_AT(N) (ARSENAL_BODY_Y + UI_H(N))
#define ARSENAL_INNER_X (ARSENAL_X + UI_W(UI_PAD))
#define ARSENAL_INNER_W (ARSENAL_W - 2 * UI_PAD)
#define ARSENAL_HALF_W ((ARSENAL_INNER_W - UI_GAP) / 2)

class liberation_arsenal {
    idd = 5251;
    movingEnable = 0;

    class controlsBackground {
        class Title: KPLIB_ui_title {
            text = "$STR_ARSENAL_TITLE";
            x = ARSENAL_X;
            y = ARSENAL_Y;
            w = UI_W(ARSENAL_W);
            h = UI_H(UI_TITLE);
        };
        class Background: KPLIB_ui_background {
            x = ARSENAL_X;
            y = ARSENAL_BODY_Y;
            w = UI_W(ARSENAL_W);
            h = UI_H(ARSENAL_CONTENT_H);
        };
        class SearchPanel: KPLIB_ui_panel {
            x = ARSENAL_INNER_X;
            y = ARSENAL_AT(UI_PAD);
            w = UI_W(ARSENAL_INNER_W);
            h = UI_H(UI_ROW);
        };
        class SearchPlaceholder: KPLIB_ui_placeholder {
            idc = 206;
            text = "$STR_UI_FILTER";
            x = ARSENAL_INNER_X;
            y = ARSENAL_AT(UI_PAD);
            w = UI_W(ARSENAL_INNER_W);
            h = UI_H(UI_ROW);
        };
        class CopyTitle: KPLIB_ui_section {
            text = "$STR_ARSENAL_COPY";
            x = ARSENAL_INNER_X;
            y = ARSENAL_AT(107);
            w = UI_W(ARSENAL_INNER_W);
            h = UI_H(UI_ROW);
        };
    };

    class controls {
        class ButtonClose: KPLIB_ui_buttonClose {
            idc = 101;
            x = ARSENAL_X + UI_W(ARSENAL_W - UI_TITLE);
            y = ARSENAL_Y;
            w = UI_W(UI_TITLE);
            h = UI_H(UI_TITLE);
        };
        class Search: KPLIB_ui_search {
            idc = 205;
            x = ARSENAL_INNER_X;
            y = ARSENAL_AT(UI_PAD);
            w = UI_W(ARSENAL_INNER_W);
            h = UI_H(UI_ROW);
        };
        class LoadoutList: KPLIB_ui_listRich {
            idc = 201;
            x = ARSENAL_INNER_X;
            y = ARSENAL_AT(8);
            w = UI_W(ARSENAL_INNER_W);
            h = UI_H(80);
        };
        class LoadButton: KPLIB_ui_buttonPrimary {
            idc = 202;
            text = "$STR_LOAD_LOADOUT";
            action = "[false] call KPLIB_fnc_player_loadArsenalLoadout";
            x = ARSENAL_INNER_X;
            y = ARSENAL_AT(90);
            w = UI_W(ARSENAL_INNER_W);
            h = UI_H(UI_BTN_H);
        };
        class EditButton: KPLIB_ui_button {
            text = "$STR_EDIT_LOADOUT";
            action = "[] call KPLIB_fnc_player_editLoadout";
            x = ARSENAL_INNER_X;
            y = ARSENAL_AT(98);
            w = UI_W(ARSENAL_HALF_W);
            h = UI_H(UI_BTN_H);
        };
        class RespawnButton: EditButton {
            text = "$STR_MAKE_RESPAWN_LOADOUT";
            action = "[] call KPLIB_fnc_player_saveRespawnLoadout";
            x = ARSENAL_INNER_X + UI_W(ARSENAL_HALF_W + UI_GAP);
        };
        class PlayersCombo: KPLIB_ui_combo {
            idc = 203;
            x = ARSENAL_INNER_X;
            y = ARSENAL_AT(113.5);
            w = UI_W(ARSENAL_INNER_W - UI_BTN_W - UI_GAP);
            h = UI_H(UI_ROW);
        };
        class TransferButton: KPLIB_ui_button {
            idc = 204;
            text = "$STR_ARSENAL_COPY_BUTTON";
            tooltip = "$STR_LOAD_PLAYER_LOADOUT";
            action = "[] call KPLIB_fnc_player_copyPlayerLoadout";
            x = ARSENAL_INNER_X + UI_W(ARSENAL_INNER_W - UI_BTN_W);
            y = ARSENAL_AT(113);
            w = UI_W(UI_BTN_W);
            h = UI_H(UI_ROW + 1);
        };
    };
};
