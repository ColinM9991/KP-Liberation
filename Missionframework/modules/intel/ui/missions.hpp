/*
    File: missions.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Dialog to pick and start a secondary mission.
*/

#define MISSIONS_W 160
#define MISSIONS_CONTENT_H 90
#define MISSIONS_X UI_CENTER_X(MISSIONS_W)
#define MISSIONS_Y UI_CENTER_Y(UI_TITLE + MISSIONS_CONTENT_H + UI_FOOTER)
#define MISSIONS_BODY_Y (MISSIONS_Y + UI_H(UI_TITLE))
#define MISSIONS_FOOTER_Y (MISSIONS_BODY_Y + UI_H(MISSIONS_CONTENT_H))
#define MISSIONS_LIST_W 48
#define MISSIONS_DETAIL_X 52
#define MISSIONS_DETAIL_W (MISSIONS_W - MISSIONS_DETAIL_X - UI_PAD)
#define MISSIONS_IMAGE_SIZE 12

class KPLIB_intel_missions {
    idd = 6842;
    movingEnable = 0;

    class controlsBackground {
        class Title: KPLIB_ui_title {
            text = "$STR_SECONDARY_OBJECTIVES_TITLE";
            x = MISSIONS_X;
            y = MISSIONS_Y;
            w = UI_W(MISSIONS_W);
            h = UI_H(UI_TITLE);
        };
        class Background: KPLIB_ui_background {
            x = MISSIONS_X;
            y = MISSIONS_BODY_Y;
            w = UI_W(MISSIONS_W);
            h = UI_H(MISSIONS_CONTENT_H);
        };
        class DetailBackground: KPLIB_ui_section {
            x = MISSIONS_X + UI_W(MISSIONS_DETAIL_X);
            y = MISSIONS_BODY_Y + UI_H(UI_PAD);
            w = UI_W(MISSIONS_DETAIL_W);
            h = UI_H(MISSIONS_CONTENT_H - 2 * UI_PAD);
        };
        class Footer: KPLIB_ui_footer {
            x = MISSIONS_X;
            y = MISSIONS_FOOTER_Y;
            w = UI_W(MISSIONS_W);
            h = UI_H(UI_FOOTER);
        };
    };

    class controls {
        class CloseCross: KPLIB_ui_buttonClose {
            x = MISSIONS_X + UI_W(MISSIONS_W - UI_TITLE);
            y = MISSIONS_Y;
            w = UI_W(UI_TITLE);
            h = UI_H(UI_TITLE);
        };
        class MissionsList: KPLIB_ui_listbox {
            idc = 101;
            onLBSelChanged = "_this call KPLIB_fnc_intel_showMission";
            x = MISSIONS_X + UI_W(UI_PAD);
            y = MISSIONS_BODY_Y + UI_H(UI_PAD);
            w = UI_W(MISSIONS_LIST_W);
            h = UI_H(MISSIONS_CONTENT_H - 2 * UI_PAD);
        };
        class MissionImage: KPLIB_ui_picture {
            idc = 106;
            x = MISSIONS_X + UI_W(MISSIONS_DETAIL_X + UI_PAD);
            y = MISSIONS_BODY_Y + UI_H(2 * UI_PAD);
            w = UI_W(MISSIONS_IMAGE_SIZE);
            h = UI_H(MISSIONS_IMAGE_SIZE);
        };
        class MissionBriefing: KPLIB_ui_group {
            x = MISSIONS_X + UI_W(MISSIONS_DETAIL_X + MISSIONS_IMAGE_SIZE + 2 * UI_PAD);
            y = MISSIONS_BODY_Y + UI_H(2 * UI_PAD);
            w = UI_W(MISSIONS_DETAIL_W - MISSIONS_IMAGE_SIZE - 3 * UI_PAD);
            h = UI_H(MISSIONS_CONTENT_H - 4 * UI_PAD);

            class controls {
                class MissionBriefingText: KPLIB_ui_structuredText {
                    idc = 102;
                    x = 0;
                    y = 0;
                    w = UI_W(MISSIONS_DETAIL_W - MISSIONS_IMAGE_SIZE - 5 * UI_PAD);
                    h = UI_H(MISSIONS_CONTENT_H - 4 * UI_PAD);
                };
            };
        };
        class LabelIntel: KPLIB_ui_text {
            idc = 107;
            font = UI_FONT_NUMBER;
            colorText[] = UI_COLOR_INTEL;
            x = MISSIONS_X + UI_W(UI_PAD);
            y = MISSIONS_FOOTER_Y + UI_H(UI_GAP);
            w = UI_W(MISSIONS_LIST_W);
            h = UI_H(UI_ROW);
        };
        class CancelButton: KPLIB_ui_button {
            idc = 104;
            text = "$STR_RECYCLING_CANCEL";
            action = "closeDialog 0";
            x = MISSIONS_X + UI_W(MISSIONS_W - 2 * (UI_BUTTON + UI_GAP));
            y = MISSIONS_FOOTER_Y + UI_H(UI_GAP);
            w = UI_W(UI_BUTTON);
            h = UI_H(UI_ROW);
        };
        class StartButton: KPLIB_ui_buttonPrimary {
            idc = 103;
            text = "$STR_SECONDARY_OBJECTIVES_START";
            action = "[] call KPLIB_fnc_intel_requestMission";
            x = MISSIONS_X + UI_W(MISSIONS_W - UI_BUTTON - UI_GAP);
            y = MISSIONS_FOOTER_Y + UI_H(UI_GAP);
            w = UI_W(UI_BUTTON);
            h = UI_H(UI_ROW);
        };
    };
};
