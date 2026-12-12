/*
    File: endScreen.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Victory screen with the campaign statistics.
*/

#define END_W 180
#define END_H 92
#define END_X UI_CENTER_X(END_W)
#define END_Y UI_CENTER_Y(END_H)
#define END_LINE(INDEX) (END_Y + UI_H(46 + (INDEX) * 7))

class KPLIB_player_endScreen {
    idd = 5651;
    movingEnable = 0;

    class controlsBackground {
        class Background: KPLIB_ui_background {
            x = END_X;
            y = END_Y;
            w = UI_W(END_W);
            h = UI_H(END_H);
        };
        class Accent: KPLIB_ui_title {
            x = END_X;
            y = END_Y;
            w = UI_W(END_W);
            h = UI_H(UI_GAP);
        };
    };

    class controls {
        class Title: KPLIB_ui_textCenter {
            text = "$STR_VICTORY_TITLE";
            font = UI_FONT_NUMBER;
            sizeEx = UI_TEXT_HUGE;
            x = END_X;
            y = END_Y + UI_H(5);
            w = UI_W(END_W);
            h = UI_H(16);
        };
        class SubTitle: Title {
            text = "$STR_VICTORY_TEXT";
            font = UI_FONT_TITLE;
            sizeEx = UI_TEXT_XL;
            y = END_Y + UI_H(22);
            h = UI_H(9);
        };
        class SubSubTitle: KPLIB_ui_textCenter {
            idc = 690;
            colorText[] = UI_COLOR_MUTED;
            sizeEx = UI_TEXT_L;
            x = END_X;
            y = END_Y + UI_H(32);
            w = UI_W(END_W);
            h = UI_H(7);
        };
        class Line1: KPLIB_ui_text {
            idc = 691;
            sizeEx = UI_TEXT_L;
            x = END_X + UI_W(20);
            y = END_LINE(0);
            w = UI_W(END_W - 40);
            h = UI_H(6);
        };
        class Line2: Line1 {
            idc = 692;
            y = END_LINE(1);
        };
        class Line3: Line1 {
            idc = 693;
            y = END_LINE(2);
        };
        class Line4: Line1 {
            idc = 694;
            y = END_LINE(3);
        };
        class Line5: Line1 {
            idc = 695;
            y = END_LINE(4);
        };
        class Line6: Line1 {
            idc = 696;
            y = END_LINE(5);
        };
    };
};
