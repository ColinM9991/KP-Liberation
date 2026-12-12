/*
    File: squad.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Squad management dialog with member details, camera view and member actions.
*/

#define SQUAD_W 200
#define SQUAD_CONTENT_H 92
#define SQUAD_X UI_CENTER_X(SQUAD_W)
#define SQUAD_Y UI_CENTER_Y(UI_TITLE + SQUAD_CONTENT_H)
#define SQUAD_BODY_Y (SQUAD_Y + UI_H(UI_TITLE))
#define SQUAD_LIST_W 48
#define SQUAD_INFO_X 52
#define SQUAD_INFO_W 50
#define SQUAD_VIEW_X 104
#define SQUAD_HALF_W 23.5

class liberation_squad {
    idd = 5155;
    movingEnable = 0;

    class controlsBackground {
        class Title: KPLIB_ui_title {
            text = "$STR_SQUAD_MANAGEMENT";
            x = SQUAD_X;
            y = SQUAD_Y;
            w = UI_W(SQUAD_W);
            h = UI_H(UI_TITLE);
        };
        class Background: KPLIB_ui_background {
            x = SQUAD_X;
            y = SQUAD_BODY_Y;
            w = UI_W(SQUAD_W);
            h = UI_H(SQUAD_CONTENT_H);
        };
        class InfoBackground: KPLIB_ui_section {
            x = SQUAD_X + UI_W(SQUAD_INFO_X);
            y = SQUAD_BODY_Y + UI_H(UI_PAD);
            w = UI_W(SQUAD_INFO_W);
            h = UI_H(56);
        };
    };

    class controls {
        class ButtonClose: KPLIB_ui_buttonClose {
            x = SQUAD_X + UI_W(SQUAD_W - UI_TITLE);
            y = SQUAD_Y;
            w = UI_W(UI_TITLE);
            h = UI_H(UI_TITLE);
        };
        class SquadList: KPLIB_ui_listbox {
            idc = 101;
            x = SQUAD_X + UI_W(UI_PAD);
            y = SQUAD_BODY_Y + UI_H(UI_PAD);
            w = UI_W(SQUAD_LIST_W);
            h = UI_H(62);
        };
        class ResupplyButton: KPLIB_ui_button {
            idc = 210;
            text = "$STR_RESUPPLY";
            tooltip = "$STR_RESUPPLY_TOOLTIP";
            action = "['resupply'] call KPLIB_fnc_player_requestSquadAction";
            x = SQUAD_X + UI_W(UI_PAD);
            y = SQUAD_BODY_Y + UI_H(66);
            w = UI_W(SQUAD_LIST_W);
            h = UI_H(UI_ROW);
        };
        class RemoveButton: KPLIB_ui_button {
            idc = 211;
            text = "$STR_REMOVE_MEMBER";
            tooltip = "$STR_REMOVE_MEMBER_TOOLTIP";
            action = "['remove'] call KPLIB_fnc_player_requestSquadAction";
            x = SQUAD_X + UI_W(UI_PAD);
            y = SQUAD_BODY_Y + UI_H(72);
            w = UI_W(SQUAD_LIST_W);
            h = UI_H(UI_ROW);
        };
        class ReplaceButton: KPLIB_ui_button {
            idc = 212;
            text = "$STR_DEPLOY_ON_MEMBER";
            tooltip = "$STR_DEPLOY_ON_MEMBER_TOOLTIP";
            action = "['deploy'] call KPLIB_fnc_player_requestSquadAction";
            x = SQUAD_X + UI_W(UI_PAD);
            y = SQUAD_BODY_Y + UI_H(78);
            w = UI_W(SQUAD_LIST_W);
            h = UI_H(UI_ROW);
        };
        class CancelButton: KPLIB_ui_button {
            idc = 214;
            text = "$STR_RECYCLING_CANCEL";
            action = "[] call KPLIB_fnc_player_requestSquadAction";
            x = SQUAD_X + UI_W(UI_PAD);
            y = SQUAD_BODY_Y + UI_H(84);
            w = UI_W(SQUAD_HALF_W);
            h = UI_H(UI_ROW);
        };
        class ConfirmButton: KPLIB_ui_buttonPrimary {
            idc = 213;
            text = "$STR_CONFIRM";
            action = "[] call KPLIB_fnc_player_confirmSquadAction";
            x = SQUAD_X + UI_W(UI_PAD + SQUAD_LIST_W - SQUAD_HALF_W);
            y = SQUAD_BODY_Y + UI_H(84);
            w = UI_W(SQUAD_HALF_W);
            h = UI_H(UI_ROW);
        };
        class NameLabel: KPLIB_ui_text {
            idc = 201;
            font = UI_FONT_TITLE;
            sizeEx = UI_TEXT_L;
            x = SQUAD_X + UI_W(SQUAD_INFO_X + UI_GAP);
            y = SQUAD_BODY_Y + UI_H(UI_PAD);
            w = UI_W(SQUAD_INFO_W - 2 * UI_GAP);
            h = UI_H(UI_TITLE);
        };
        class ClassLabel: NameLabel {
            idc = 202;
            font = "RobotoCondensedLight";
            sizeEx = UI_TEXT_M;
            y = SQUAD_BODY_Y + UI_H(9);
            h = UI_H(UI_ROW);
        };
        class HealthLabel: NameLabel {
            idc = 203;
            font = "RobotoCondensedLight";
            sizeEx = UI_TEXT_M;
            y = SQUAD_BODY_Y + UI_H(15);
            h = UI_H(UI_ROW);
        };
        class DistanceLabel: NameLabel {
            idc = 204;
            font = "RobotoCondensedLight";
            sizeEx = UI_TEXT_M;
            y = SQUAD_BODY_Y + UI_H(21);
            h = UI_H(UI_ROW);
        };
        class PrimaryLabel: NameLabel {
            idc = 205;
            font = "RobotoCondensedLight";
            sizeEx = UI_TEXT_M;
            y = SQUAD_BODY_Y + UI_H(28);
            h = UI_H(UI_ROW);
        };
        class PrimaryMagsLabel: NameLabel {
            idc = 206;
            font = "RobotoCondensedLight";
            sizeEx = UI_TEXT_M;
            y = SQUAD_BODY_Y + UI_H(34);
            h = UI_H(UI_ROW);
        };
        class SecondaryLabel: NameLabel {
            idc = 207;
            font = "RobotoCondensedLight";
            sizeEx = UI_TEXT_M;
            y = SQUAD_BODY_Y + UI_H(41);
            h = UI_H(UI_ROW);
        };
        class SecondaryMagsLabel: NameLabel {
            idc = 208;
            font = "RobotoCondensedLight";
            sizeEx = UI_TEXT_M;
            y = SQUAD_BODY_Y + UI_H(47);
            h = UI_H(UI_ROW);
        };
        class VehicleLabel: NameLabel {
            idc = 209;
            font = "RobotoCondensedLight";
            sizeEx = UI_TEXT_M;
            y = SQUAD_BODY_Y + UI_H(53);
            h = UI_H(UI_ROW);
        };
        class DeployMap: KPLIB_ui_map {
            idc = 100;
            x = SQUAD_X + UI_W(SQUAD_INFO_X);
            y = SQUAD_BODY_Y + UI_H(60);
            w = UI_W(SQUAD_INFO_W);
            h = UI_H(SQUAD_CONTENT_H - 60 - UI_PAD);
        };
        class PiPZone: KPLIB_ui_picture {
            idc = 333;
            style = ST_PICTURE;
            text = "#(argb,512,512,1)r2t(rtt,1.333)";
            x = SQUAD_X + UI_W(SQUAD_VIEW_X);
            y = SQUAD_BODY_Y + UI_H(UI_PAD);
            w = UI_W(SQUAD_W - SQUAD_VIEW_X - UI_PAD);
            h = UI_H(SQUAD_CONTENT_H - 2 * UI_PAD);
        };
    };
};
