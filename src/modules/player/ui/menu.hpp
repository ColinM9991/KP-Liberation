/*
    File: menu.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Start menu shown when the player joins, with the mission name and the deploy and how to play buttons.
*/

#define MENU_W 80
#define MENU_H 56
#define MENU_X (safeZoneX + UI_W(16))
#define MENU_Y UI_CENTER_Y(MENU_H)
#define MENU_AT(N) (MENU_Y + UI_H(N))
#define MENU_INNER_X (MENU_X + UI_W(4))
#define MENU_INNER_W (MENU_W - 8)

class liberation_menu {
    idd = 5651;
    movingEnable = 0;

    class controlsBackground {
        class Background: KPLIB_ui_background {
            x = MENU_X;
            y = MENU_Y;
            w = UI_W(MENU_W);
            h = UI_H(MENU_H);
        };
        class Accent: KPLIB_ui_title {
            x = MENU_X;
            y = MENU_Y;
            w = UI_W(MENU_W);
            h = UI_H(UI_GAP);
        };
        class Flag: KPLIB_ui_picture {
            text = "res\flag_kp_co.paa";
            x = MENU_INNER_X;
            y = MENU_AT(5);
            w = UI_W(16);
            h = UI_H(16);
        };
        class Name: KPLIB_ui_text {
            text = "$STR_DIARY_SUBJECT";
            font = UI_FONT_NUMBER;
            sizeEx = UI_TEXT_XL;
            x = MENU_INNER_X + UI_W(18);
            y = MENU_AT(6);
            w = UI_W(MENU_INNER_W - 18);
            h = UI_H(9);
        };
        class Version: KPLIB_ui_textSmall {
            text = "$STR_MISSION_VERSION";
            x = MENU_INNER_X + UI_W(18);
            y = MENU_AT(15);
            w = UI_W(MENU_INNER_W - 18);
            h = UI_H(UI_ROW);
        };
    };

    class controls {
        class Start: KPLIB_ui_buttonPrimary {
            idc = 321;
            text = "$STR_DEPLOY_BUTTON";
            font = UI_FONT_TITLE;
            sizeEx = UI_TEXT_L;
            action = "[false] call KPLIB_fnc_player_closeMenu";
            x = MENU_INNER_X;
            y = MENU_AT(27);
            w = UI_W(MENU_INNER_W);
            h = UI_H(10);
        };
        class Help: KPLIB_ui_button {
            idc = 322;
            text = "$STR_TUTO_TITLE";
            action = "[true] call KPLIB_fnc_player_closeMenu";
            x = MENU_INNER_X;
            y = MENU_AT(39);
            w = UI_W(MENU_INNER_W);
            h = UI_H(UI_BTN_H);
        };
    };
};
