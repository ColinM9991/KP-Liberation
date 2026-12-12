/*
    File: deploy.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Deploy dialog to pick a loadout and a spawn point.
*/

#define DEPLOY_W 80
#define DEPLOY_CONTENT_H 122
#define DEPLOY_X (safeZoneX + UI_W(16))
#define DEPLOY_Y UI_CENTER_Y(UI_TITLE + DEPLOY_CONTENT_H + UI_FOOTER)
#define DEPLOY_BODY_Y (DEPLOY_Y + UI_H(UI_TITLE))
#define DEPLOY_FOOTER_Y (DEPLOY_BODY_Y + UI_H(DEPLOY_CONTENT_H))
#define DEPLOY_INNER_X (DEPLOY_X + UI_W(UI_PAD))
#define DEPLOY_INNER_W (DEPLOY_W - 2 * UI_PAD)
#define DEPLOY_MAP_Y 74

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
        class Footer: KPLIB_ui_footer {
            x = DEPLOY_X;
            y = DEPLOY_FOOTER_Y;
            w = UI_W(DEPLOY_W);
            h = UI_H(UI_FOOTER);
        };
        class LabelLoadout: KPLIB_ui_textMuted {
            text = "$STR_LOADOUT";
            x = DEPLOY_INNER_X;
            y = DEPLOY_BODY_Y + UI_H(UI_PAD);
            w = UI_W(DEPLOY_INNER_W);
            h = UI_H(UI_ROW);
        };
        class LabelDeploy: LabelLoadout {
            text = "$STR_SPAWN_POINT";
            y = DEPLOY_BODY_Y + UI_H(15);
        };
    };

    class controls {
        class LoadoutsCombo: KPLIB_ui_combo {
            idc = 203;
            x = DEPLOY_INNER_X;
            y = DEPLOY_BODY_Y + UI_H(8);
            w = UI_W(DEPLOY_INNER_W);
            h = UI_H(UI_ROW);
        };
        class DeployList: KPLIB_ui_listbox {
            idc = 201;
            x = DEPLOY_INNER_X;
            y = DEPLOY_BODY_Y + UI_H(21);
            w = UI_W(DEPLOY_INNER_W);
            h = UI_H(DEPLOY_MAP_Y - 21 - UI_PAD);
        };
        class DeployMap: KPLIB_ui_map {
            idc = 251;
            x = DEPLOY_INNER_X;
            y = DEPLOY_BODY_Y + UI_H(DEPLOY_MAP_Y);
            w = UI_W(DEPLOY_INNER_W);
            h = UI_H(DEPLOY_CONTENT_H - DEPLOY_MAP_Y - UI_PAD);
        };
        class MapButton: KPLIB_ui_button {
            text = "<>";
            action = "[] call KPLIB_fnc_player_toggleDeployMap";
            x = DEPLOY_INNER_X + UI_W(DEPLOY_INNER_W - UI_ROW);
            y = DEPLOY_BODY_Y + UI_H(DEPLOY_MAP_Y);
            w = UI_W(UI_ROW);
            h = UI_H(UI_ROW);
        };
        class DeployButton: KPLIB_ui_buttonPrimary {
            idc = 202;
            text = "$STR_DEPLOY_BUTTON";
            action = "[] call KPLIB_fnc_player_deploy";
            x = DEPLOY_INNER_X;
            y = DEPLOY_FOOTER_Y + UI_H(UI_GAP);
            w = UI_W(DEPLOY_INNER_W);
            h = UI_H(UI_ROW);
        };
    };
};
