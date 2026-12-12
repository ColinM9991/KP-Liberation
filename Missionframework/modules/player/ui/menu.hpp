/*
    File: menu.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Start menu shown after the intro with the deploy and tutorial choices.
*/

#define MENU_W 80
#define MENU_H 54
#define MENU_X (safeZoneX + UI_W(16))
#define MENU_Y UI_CENTER_Y(MENU_H)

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
        class Name: KPLIB_ui_text {
            text = "$STR_DIARY_SUBJECT";
            font = UI_FONT_NUMBER;
            sizeEx = UI_TEXT_HUGE;
            x = MENU_X + UI_W(4);
            y = MENU_Y + UI_H(4);
            w = UI_W(MENU_W - 8);
            h = UI_H(14);
        };
        class Version: KPLIB_ui_textMuted {
            text = "$STR_MISSION_VERSION";
            x = MENU_X + UI_W(4);
            y = MENU_Y + UI_H(18);
            w = UI_W(MENU_W - 8);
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
            x = MENU_X + UI_W(4);
            y = MENU_Y + UI_H(28);
            w = UI_W(MENU_W - 8);
            h = UI_H(9);
        };
        class Help: KPLIB_ui_button {
            idc = 322;
            text = "$STR_TUTO_TITLE";
            action = "[true] call KPLIB_fnc_player_closeMenu";
            x = MENU_X + UI_W(4);
            y = MENU_Y + UI_H(40);
            w = UI_W(MENU_W - 8);
            h = UI_H(9);
        };
    };
};
