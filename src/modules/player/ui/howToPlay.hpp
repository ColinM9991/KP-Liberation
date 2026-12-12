/*
    File: howToPlay.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        How to play dialog with the tutorial chapters.
*/

#define HOWTO_W 180
#define HOWTO_CONTENT_H 110
#define HOWTO_X UI_CENTER_X(HOWTO_W)
#define HOWTO_Y UI_CENTER_Y(UI_TITLE + HOWTO_CONTENT_H)
#define HOWTO_BODY_Y (HOWTO_Y + UI_H(UI_TITLE))
#define HOWTO_BODY_BOTTOM (HOWTO_BODY_Y + UI_H(HOWTO_CONTENT_H))
#define HOWTO_AT(N) (HOWTO_BODY_Y + UI_H(N))
#define HOWTO_LIST_W 50
#define HOWTO_PAGE_X (HOWTO_X + UI_W(54))
#define HOWTO_PAGE_W (HOWTO_W - 54 - UI_PAD)
#define HOWTO_TEXT_H (HOWTO_CONTENT_H - 12 - 3 * UI_PAD - UI_BTN_H)

class liberation_tutorial {
    idd = 5353;
    movingEnable = 0;

    class controlsBackground {
        class Title: KPLIB_ui_title {
            text = "$STR_TUTO_TITLE";
            x = HOWTO_X;
            y = HOWTO_Y;
            w = UI_W(HOWTO_W);
            h = UI_H(UI_TITLE);
        };
        class Background: KPLIB_ui_background {
            x = HOWTO_X;
            y = HOWTO_BODY_Y;
            w = UI_W(HOWTO_W);
            h = UI_H(HOWTO_CONTENT_H);
        };
    };

    class controls {
        class TutorialList: KPLIB_ui_listRich {
            idc = 513;
            x = HOWTO_X + UI_W(UI_PAD);
            y = HOWTO_AT(UI_PAD);
            w = UI_W(HOWTO_LIST_W);
            h = UI_H(HOWTO_CONTENT_H - 2 * UI_PAD);
        };
        class ChapterLabel: KPLIB_ui_textSmall {
            idc = 516;
            x = HOWTO_PAGE_X;
            y = HOWTO_AT(UI_PAD);
            w = UI_W(HOWTO_PAGE_W);
            h = UI_H(4);
        };
        class HeaderTuto: KPLIB_ui_textName {
            idc = 514;
            x = HOWTO_PAGE_X;
            y = HOWTO_AT(6);
            w = UI_W(HOWTO_PAGE_W);
            h = UI_H(7);
        };
        class TutoControlGroup: KPLIB_ui_group {
            x = HOWTO_PAGE_X;
            y = HOWTO_AT(14);
            w = UI_W(HOWTO_PAGE_W);
            h = UI_H(HOWTO_TEXT_H);
            class controls {
                class TutoStructuredText: KPLIB_ui_structuredText {
                    idc = 515;
                    x = 0;
                    y = 0;
                    w = UI_W(HOWTO_PAGE_W - UI_PAD);
                    h = UI_H(HOWTO_TEXT_H);
                };
            };
        };
        class PreviousButton: KPLIB_ui_button {
            idc = 517;
            text = "$STR_TUTO_PREVIOUS";
            action = "[-1] call KPLIB_fnc_player_stepHowToPlay";
            x = HOWTO_PAGE_X;
            y = UI_BTN_Y(HOWTO_BODY_BOTTOM);
            w = UI_W(UI_BTN_W);
            h = UI_H(UI_BTN_H);
        };
        class NextButton: PreviousButton {
            idc = 518;
            text = "$STR_TUTO_NEXT";
            action = "[1] call KPLIB_fnc_player_stepHowToPlay";
            x = HOWTO_PAGE_X + UI_W(UI_BTN_W + UI_GAP);
        };
        class CloseButton: KPLIB_ui_buttonPrimary {
            idc = 512;
            text = "$STR_TUTO_GOTIT";
            action = "closeDialog 0";
            x = UI_BTN_X(HOWTO_X, HOWTO_W, 0);
            y = UI_BTN_Y(HOWTO_BODY_BOTTOM);
            w = UI_W(UI_BTN_W);
            h = UI_H(UI_BTN_H);
        };
    };
};
