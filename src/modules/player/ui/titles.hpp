/*
    File: titles.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Intro credits, mission name splash and the fast travel fade.
*/

class intro1 {
    idd = -1;
    duration = 4;
    fadeIn = 1;
    fadeOut = 1;
    movingEnable = 0;

    class controls {
        class Credits: KPLIB_ui_textCenter {
            text = "[GREUH], the Killah Potatoes and ColinM9991 present";
            font = UI_FONT_TITLE;
            sizeEx = UI_TEXT_XL;
            shadow = 2;
            x = safeZoneX;
            y = safeZoneY + safeZoneH * 0.65;
            w = safeZoneW;
            h = UI_H(10);
        };
    };
};

class intro2 {
    idd = -1;
    duration = 7;
    fadeIn = 1;
    fadeOut = 1;
    movingEnable = 0;

    class controls {
        class Name: KPLIB_ui_textCenter {
            text = "$STR_DIARY_SUBJECT";
            font = UI_FONT_NUMBER;
            sizeEx = 3 * UI_TEXT_HUGE;
            shadow = 2;
            x = safeZoneX;
            y = UI_CENTER_Y(40);
            w = safeZoneW;
            h = UI_H(36);
        };
        class Accent: KPLIB_ui_title {
            x = UI_CENTER_X(120);
            y = UI_CENTER_Y(40) + UI_H(36);
            w = UI_W(120);
            h = UI_H(UI_GAP);
        };
        class Version: KPLIB_ui_textCenter {
            text = "$STR_MISSION_VERSION";
            font = UI_FONT_TITLE;
            sizeEx = UI_TEXT_XL;
            shadow = 2;
            x = safeZoneX;
            y = UI_CENTER_Y(40) + UI_H(39);
            w = safeZoneW;
            h = UI_H(10);
        };
    };
};

class fasttravel {
    idd = -1;
    duration = 4;
    movingEnable = 0;

    class controls {
        class Blackout: ctrlStatic {
            colorBackground[] = {0, 0, 0, 1};
            x = safeZoneXAbs;
            y = safeZoneY;
            w = safeZoneWAbs;
            h = safeZoneH;
        };
        class Label: KPLIB_ui_textCenter {
            text = "$STR_DEPLOY_IN_PROGRESS";
            font = UI_FONT_TITLE;
            sizeEx = UI_TEXT_XL;
            x = safeZoneX;
            y = safeZoneY + safeZoneH * 0.75;
            w = safeZoneW;
            h = UI_H(10);
        };
    };
};
