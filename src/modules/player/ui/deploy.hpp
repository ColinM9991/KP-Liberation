/*
    File: deploy.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Deploy dialog to pick a loadout and a spawn point on the map.
*/

#define DEPLOY_W 176
#define DEPLOY_CONTENT_H 120
#define DEPLOY_SIDE_W 66
#define DEPLOY_X (safeZoneX + UI_W(16))
#define DEPLOY_Y UI_CENTER_Y(UI_TITLE + DEPLOY_CONTENT_H)
#define DEPLOY_BODY_Y (DEPLOY_Y + UI_H(UI_TITLE))
#define DEPLOY_BODY_BOTTOM (DEPLOY_BODY_Y + UI_H(DEPLOY_CONTENT_H))
#define DEPLOY_INNER_X (DEPLOY_X + UI_W(UI_PAD))
#define DEPLOY_MAP_X (DEPLOY_INNER_X + UI_W(DEPLOY_SIDE_W + UI_PAD))
#define DEPLOY_MAP_W (DEPLOY_W - DEPLOY_SIDE_W - 3 * UI_PAD)
#define DEPLOY_MAP_H (DEPLOY_CONTENT_H - 3 * UI_PAD - UI_BTN_H)

class liberation_deploy {
    idd = 5201;
    movingEnable = 0;

    class controlsBackground {
        class Title: KPLIB_ui_title {
            text = "$STR_DEPLOY_TITLE";
            x = DEPLOY_X;
            y = DEPLOY_Y;
            w = UI_W(DEPLOY_W);
            h = UI_H(UI_TITLE);
        };
        class Background: KPLIB_ui_background {
            idc = 198;
            x = DEPLOY_X;
            y = DEPLOY_BODY_Y;
            w = UI_W(DEPLOY_W);
            h = UI_H(DEPLOY_CONTENT_H);
        };
        class LabelLoadout: KPLIB_ui_textSmall {
            text = "$STR_LOADOUT";
            x = DEPLOY_INNER_X;
            y = DEPLOY_BODY_Y + UI_H(UI_PAD);
            w = UI_W(DEPLOY_SIDE_W);
            h = UI_H(UI_ROW);
        };
        class LabelDeploy: LabelLoadout {
            text = "$STR_SPAWN_POINT";
            y = DEPLOY_BODY_Y + UI_H(16);
        };
    };

    class controls {
        class LoadoutsCombo: KPLIB_ui_combo {
            idc = 203;
            x = DEPLOY_INNER_X;
            y = DEPLOY_BODY_Y + UI_H(8);
            w = UI_W(DEPLOY_SIDE_W);
            h = UI_H(UI_ROW);
        };
        class DeployList: KPLIB_ui_listRich {
            idc = 201;
            x = DEPLOY_INNER_X;
            y = DEPLOY_BODY_Y + UI_H(22);
            w = UI_W(DEPLOY_SIDE_W);
            h = UI_H(DEPLOY_CONTENT_H - 22 - UI_PAD);
        };
        class DeployMap: KPLIB_ui_map {
            idc = 251;
            x = DEPLOY_MAP_X;
            y = DEPLOY_BODY_Y + UI_H(UI_PAD);
            w = UI_W(DEPLOY_MAP_W);
            h = UI_H(DEPLOY_MAP_H);
        };
        class Status: KPLIB_ui_textMuted {
            idc = 204;
            x = DEPLOY_MAP_X;
            y = UI_BTN_Y(DEPLOY_BODY_BOTTOM);
            w = UI_W(DEPLOY_MAP_W - UI_BTN_W - UI_GAP);
            h = UI_H(UI_BTN_H);
        };
        class DeployButton: KPLIB_ui_buttonPrimary {
            idc = 202;
            text = "$STR_DEPLOY_BUTTON";
            action = "[] call KPLIB_fnc_player_deploy";
            x = UI_BTN_X(DEPLOY_X, DEPLOY_W, 0);
            y = UI_BTN_Y(DEPLOY_BODY_BOTTOM);
            w = UI_W(UI_BTN_W);
            h = UI_H(UI_BTN_H);
        };
    };
};
