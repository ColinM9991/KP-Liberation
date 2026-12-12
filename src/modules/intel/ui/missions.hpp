/*
    File: missions.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Dialog to pick and start a secondary mission paid with intel.
*/

#define MISSIONS_W 160
#define MISSIONS_CONTENT_H 100
#define MISSIONS_X UI_CENTER_X(MISSIONS_W)
#define MISSIONS_Y UI_CENTER_Y(UI_TITLE + MISSIONS_CONTENT_H)
#define MISSIONS_BODY_Y (MISSIONS_Y + UI_H(UI_TITLE))
#define MISSIONS_BODY_BOTTOM (MISSIONS_BODY_Y + UI_H(MISSIONS_CONTENT_H))
#define MISSIONS_AT(N) (MISSIONS_BODY_Y + UI_H(N))
#define MISSIONS_LIST_W 56
#define MISSIONS_DETAIL_X (MISSIONS_X + UI_W(60))
#define MISSIONS_DETAIL_W (MISSIONS_W - 60 - UI_PAD)
#define MISSIONS_BANNER_H 12
#define MISSIONS_BRIEFING_Y (UI_PAD + MISSIONS_BANNER_H + UI_PAD)
#define MISSIONS_COST_Y (MISSIONS_CONTENT_H - 2 * UI_PAD - UI_BTN_H - UI_ROW)
#define MISSIONS_REWARD_Y (MISSIONS_COST_Y - UI_GAP - UI_ROW)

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
        class IntelIcon: KPLIB_ui_picture {
            text = UI_ICON_INTEL;
            x = MISSIONS_X + UI_W(MISSIONS_W - UI_TITLE - 22);
            y = MISSIONS_Y + UI_H(1);
            w = UI_W(4);
            h = UI_H(4);
        };
        class Background: KPLIB_ui_background {
            x = MISSIONS_X;
            y = MISSIONS_BODY_Y;
            w = UI_W(MISSIONS_W);
            h = UI_H(MISSIONS_CONTENT_H);
        };
        class Banner: KPLIB_ui_section {
            x = MISSIONS_DETAIL_X;
            y = MISSIONS_AT(UI_PAD);
            w = UI_W(MISSIONS_DETAIL_W);
            h = UI_H(MISSIONS_BANNER_H);
        };
        class RewardTitle: KPLIB_ui_section {
            text = "$STR_SECONDARY_REWARD";
            x = MISSIONS_DETAIL_X;
            y = MISSIONS_AT(MISSIONS_REWARD_Y);
            w = UI_W(MISSIONS_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class CostTitle: KPLIB_ui_section {
            text = "$STR_SECONDARY_COST";
            x = MISSIONS_DETAIL_X;
            y = MISSIONS_AT(MISSIONS_COST_Y);
            w = UI_W(MISSIONS_DETAIL_W);
            h = UI_H(UI_ROW);
        };
    };

    class controls {
        class CloseCross: KPLIB_ui_buttonClose {
            x = MISSIONS_X + UI_W(MISSIONS_W - UI_TITLE);
            y = MISSIONS_Y;
            w = UI_W(UI_TITLE);
            h = UI_H(UI_TITLE);
        };
        class LabelIntel: KPLIB_ui_text {
            idc = 107;
            font = UI_FONT_NUMBER;
            x = MISSIONS_X + UI_W(MISSIONS_W - UI_TITLE - 17);
            y = MISSIONS_Y;
            w = UI_W(16);
            h = UI_H(UI_TITLE);
        };
        class MissionsList: KPLIB_ui_listRich {
            idc = 101;
            rowHeight = UI_H(12);
            columns[] = {0, 0.62};
            onLBSelChanged = "_this call KPLIB_fnc_intel_showMission";
            x = MISSIONS_X + UI_W(UI_PAD);
            y = MISSIONS_AT(UI_PAD);
            w = UI_W(MISSIONS_LIST_W);
            h = UI_H(MISSIONS_CONTENT_H - 2 * UI_PAD);
        };
        class MissionImage: KPLIB_ui_picture {
            idc = 106;
            x = MISSIONS_DETAIL_X + UI_W(UI_PAD);
            y = MISSIONS_AT(UI_PAD + 1);
            w = UI_W(MISSIONS_BANNER_H - 2);
            h = UI_H(MISSIONS_BANNER_H - 2);
        };
        class MissionTitle: KPLIB_ui_textName {
            idc = 105;
            x = MISSIONS_DETAIL_X + UI_W(MISSIONS_BANNER_H + UI_PAD);
            y = MISSIONS_AT(UI_PAD);
            w = UI_W(MISSIONS_DETAIL_W - MISSIONS_BANNER_H - 2 * UI_PAD);
            h = UI_H(MISSIONS_BANNER_H);
        };
        class MissionBriefing: KPLIB_ui_group {
            x = MISSIONS_DETAIL_X;
            y = MISSIONS_AT(MISSIONS_BRIEFING_Y);
            w = UI_W(MISSIONS_DETAIL_W);
            h = UI_H(MISSIONS_REWARD_Y - MISSIONS_BRIEFING_Y - UI_GAP);
            class controls {
                class MissionBriefingText: KPLIB_ui_structuredText {
                    idc = 102;
                    x = 0;
                    y = 0;
                    w = UI_W(MISSIONS_DETAIL_W - UI_PAD);
                    h = UI_H(MISSIONS_REWARD_Y - MISSIONS_BRIEFING_Y - UI_GAP);
                };
            };
        };
        class LabelReward: KPLIB_ui_sectionRight {
            idc = 109;
            colorText[] = UI_COLOR_ACTIVE;
            x = MISSIONS_DETAIL_X;
            y = MISSIONS_AT(MISSIONS_REWARD_Y);
            w = UI_W(MISSIONS_DETAIL_W - UI_GAP);
            h = UI_H(UI_ROW);
        };
        class LabelCost: KPLIB_ui_sectionRight {
            idc = 108;
            colorText[] = UI_COLOR_INTEL;
            x = MISSIONS_DETAIL_X;
            y = MISSIONS_AT(MISSIONS_COST_Y);
            w = UI_W(MISSIONS_DETAIL_W - UI_GAP);
            h = UI_H(UI_ROW);
        };
        class CancelButton: KPLIB_ui_button {
            idc = 104;
            text = "$STR_CLOSE";
            action = "closeDialog 0";
            x = UI_BTN_X(MISSIONS_X, MISSIONS_W, 1);
            y = UI_BTN_Y(MISSIONS_BODY_BOTTOM);
            w = UI_W(UI_BTN_W);
            h = UI_H(UI_BTN_H);
        };
        class StartButton: KPLIB_ui_buttonPrimary {
            idc = 103;
            text = "$STR_SECONDARY_OBJECTIVES_START";
            action = "[] call KPLIB_fnc_intel_requestMission";
            x = UI_BTN_X(MISSIONS_X, MISSIONS_W, 0);
            y = UI_BTN_Y(MISSIONS_BODY_BOTTOM);
            w = UI_W(UI_BTN_W);
            h = UI_H(UI_BTN_H);
        };
    };
};
