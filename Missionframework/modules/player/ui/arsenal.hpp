/*
    File: arsenal.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Loadout dialog to load, edit, share and set respawn loadouts.
*/

#define ARSENAL_W 80
#define ARSENAL_CONTENT_H 122
#define ARSENAL_X (safeZoneX + UI_W(16))
#define ARSENAL_Y UI_CENTER_Y(UI_TITLE + ARSENAL_CONTENT_H)
#define ARSENAL_BODY_Y (ARSENAL_Y + UI_H(UI_TITLE))
#define ARSENAL_INNER_X (ARSENAL_X + UI_W(UI_PAD))
#define ARSENAL_INNER_W (ARSENAL_W - 2 * UI_PAD)
#define ARSENAL_ROW(INDEX) (ARSENAL_BODY_Y + UI_H(ARSENAL_CONTENT_H - UI_PAD - (5 - (INDEX)) * 6 + 1))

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
    };

    class controls {
        class ButtonClose: KPLIB_ui_buttonClose {
            idc = 101;
            x = ARSENAL_X + UI_W(ARSENAL_W - UI_TITLE);
            y = ARSENAL_Y;
            w = UI_W(UI_TITLE);
            h = UI_H(UI_TITLE);
        };
        class LoadoutList: KPLIB_ui_listbox {
            idc = 201;
            x = ARSENAL_INNER_X;
            y = ARSENAL_BODY_Y + UI_H(UI_PAD);
            w = UI_W(ARSENAL_INNER_W);
            h = UI_H(ARSENAL_CONTENT_H - 2 * UI_PAD - 5 * 6);
        };
        class LoadButton: KPLIB_ui_buttonPrimary {
            idc = 202;
            text = "$STR_LOAD_LOADOUT";
            action = "[false] call KPLIB_fnc_player_loadArsenalLoadout";
            x = ARSENAL_INNER_X;
            y = ARSENAL_ROW(0);
            w = UI_W(ARSENAL_INNER_W);
            h = UI_H(UI_ROW);
        };
        class EditButton: KPLIB_ui_button {
            text = "$STR_EDIT_LOADOUT";
            action = "[] call KPLIB_fnc_player_editLoadout";
            x = ARSENAL_INNER_X;
            y = ARSENAL_ROW(1);
            w = UI_W(ARSENAL_INNER_W);
            h = UI_H(UI_ROW);
        };
        class RespawnButton: EditButton {
            text = "$STR_MAKE_RESPAWN_LOADOUT";
            action = "[] call KPLIB_fnc_player_saveRespawnLoadout";
            y = ARSENAL_ROW(2);
        };
        class PlayersCombo: KPLIB_ui_combo {
            idc = 203;
            x = ARSENAL_INNER_X;
            y = ARSENAL_ROW(3);
            w = UI_W(ARSENAL_INNER_W);
            h = UI_H(UI_ROW);
        };
        class TransferButton: EditButton {
            idc = 204;
            text = "$STR_LOAD_PLAYER_LOADOUT";
            action = "[] call KPLIB_fnc_player_copyPlayerLoadout";
            y = ARSENAL_ROW(4);
        };
    };
};
