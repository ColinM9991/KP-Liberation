/*
    File: howToPlay.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        How to play dialog with the tutorial pages.
*/

#define HOWTO_W 180
#define HOWTO_CONTENT_H 110
#define HOWTO_X UI_CENTER_X(HOWTO_W)
#define HOWTO_Y UI_CENTER_Y(UI_TITLE + HOWTO_CONTENT_H + UI_FOOTER)
#define HOWTO_BODY_Y (HOWTO_Y + UI_H(UI_TITLE))
#define HOWTO_FOOTER_Y (HOWTO_BODY_Y + UI_H(HOWTO_CONTENT_H))
#define HOWTO_LIST_W 50
#define HOWTO_PAGE_X 54
#define HOWTO_PAGE_W (HOWTO_W - HOWTO_PAGE_X - UI_PAD)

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
        class PageBackground: KPLIB_ui_section {
            x = HOWTO_X + UI_W(HOWTO_PAGE_X);
            y = HOWTO_BODY_Y + UI_H(UI_PAD);
            w = UI_W(HOWTO_PAGE_W);
            h = UI_H(HOWTO_CONTENT_H - 2 * UI_PAD);
        };
        class Footer: KPLIB_ui_footer {
            x = HOWTO_X;
            y = HOWTO_FOOTER_Y;
            w = UI_W(HOWTO_W);
            h = UI_H(UI_FOOTER);
        };
    };

    class controls {
        class TutorialList: KPLIB_ui_listbox {
            idc = 513;
            x = HOWTO_X + UI_W(UI_PAD);
            y = HOWTO_BODY_Y + UI_H(UI_PAD);
            w = UI_W(HOWTO_LIST_W);
            h = UI_H(HOWTO_CONTENT_H - 2 * UI_PAD);
        };
        class HeaderTuto: KPLIB_ui_text {
            idc = 514;
            font = UI_FONT_TITLE;
            sizeEx = UI_TEXT_L;
            x = HOWTO_X + UI_W(HOWTO_PAGE_X + UI_PAD);
            y = HOWTO_BODY_Y + UI_H(2 * UI_PAD);
            w = UI_W(HOWTO_PAGE_W - 2 * UI_PAD);
            h = UI_H(UI_TITLE);
        };
        class TutoControlGroup: KPLIB_ui_group {
            x = HOWTO_X + UI_W(HOWTO_PAGE_X + UI_PAD);
            y = HOWTO_BODY_Y + UI_H(2 * UI_PAD + UI_TITLE + UI_GAP);
            w = UI_W(HOWTO_PAGE_W - 2 * UI_PAD);
            h = UI_H(HOWTO_CONTENT_H - 4 * UI_PAD - UI_TITLE - UI_GAP);

            class controls {
                class TutoStructuredText: KPLIB_ui_structuredText {
                    idc = 515;
                    x = 0;
                    y = 0;
                    w = UI_W(HOWTO_PAGE_W - 4 * UI_PAD);
                    h = UI_H(HOWTO_CONTENT_H - 4 * UI_PAD - UI_TITLE - UI_GAP);
                };
            };
        };
        class CloseButton: KPLIB_ui_buttonPrimary {
            idc = 512;
            text = "$STR_TUTO_GOTIT";
            action = "closeDialog 0";
            x = HOWTO_X + UI_W(HOWTO_W - UI_BUTTON - UI_GAP);
            y = HOWTO_FOOTER_Y + UI_H(UI_GAP);
            w = UI_W(UI_BUTTON);
            h = UI_H(UI_ROW);
        };
    };
};
