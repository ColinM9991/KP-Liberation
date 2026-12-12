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
#define SQUAD_CONTENT_H 116
#define SQUAD_X UI_CENTER_X(SQUAD_W)
#define SQUAD_Y UI_CENTER_Y(UI_TITLE + SQUAD_CONTENT_H)
#define SQUAD_BODY_Y (SQUAD_Y + UI_H(UI_TITLE))
#define SQUAD_AT(N) (SQUAD_BODY_Y + UI_H(N))
#define SQUAD_LIST_X (SQUAD_X + UI_W(UI_PAD))
#define SQUAD_LIST_W 50
#define SQUAD_INFO_X (SQUAD_X + UI_W(54))
#define SQUAD_INFO_W 60
#define SQUAD_VIEW_X (SQUAD_X + UI_W(116))
#define SQUAD_VIEW_W (SQUAD_W - 116 - UI_PAD)
#define SQUAD_KEY_W 26
#define SQUAD_HALF_W ((SQUAD_LIST_W - UI_GAP) / 2)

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
        class HealthKey: KPLIB_ui_textMuted {
            text = "$STR_HEALTH";
            x = SQUAD_INFO_X;
            y = SQUAD_AT(15);
            w = UI_W(SQUAD_KEY_W);
            h = UI_H(UI_ROW);
        };
        class HealthTrack: KPLIB_ui_track {
            x = SQUAD_INFO_X;
            y = SQUAD_AT(20.5);
            w = UI_W(SQUAD_INFO_W);
            h = UI_H(UI_BAR);
        };
        class DistanceKey: KPLIB_ui_textMuted {
            text = "$STR_DISTANCE";
            x = SQUAD_INFO_X;
            y = SQUAD_AT(24);
            w = UI_W(SQUAD_KEY_W);
            h = UI_H(UI_ROW);
        };
        class PrimaryKey: KPLIB_ui_textMuted {
            text = "$STR_PRIMARY_WEAPON";
            x = SQUAD_INFO_X;
            y = SQUAD_AT(29);
            w = UI_W(SQUAD_KEY_W);
            h = UI_H(UI_ROW);
        };
        class PrimaryMagsKey: KPLIB_ui_textMuted {
            text = "$STR_AMMO";
            x = SQUAD_INFO_X;
            y = SQUAD_AT(34);
            w = UI_W(SQUAD_KEY_W);
            h = UI_H(UI_ROW);
        };
        class SecondaryKey: KPLIB_ui_textMuted {
            text = "$STR_SECONDARY_WEAPON";
            x = SQUAD_INFO_X;
            y = SQUAD_AT(39);
            w = UI_W(SQUAD_KEY_W);
            h = UI_H(UI_ROW);
        };
        class SecondaryMagsKey: KPLIB_ui_textMuted {
            text = "$STR_AMMO";
            x = SQUAD_INFO_X;
            y = SQUAD_AT(44);
            w = UI_W(SQUAD_KEY_W);
            h = UI_H(UI_ROW);
        };
        class VehicleKey: KPLIB_ui_textMuted {
            text = "$STR_SQUAD_SEAT";
            x = SQUAD_INFO_X;
            y = SQUAD_AT(49);
            w = UI_W(SQUAD_KEY_W);
            h = UI_H(UI_ROW);
        };
    };

    class controls {
        class ButtonClose: KPLIB_ui_buttonClose {
            x = SQUAD_X + UI_W(SQUAD_W - UI_TITLE);
            y = SQUAD_Y;
            w = UI_W(UI_TITLE);
            h = UI_H(UI_TITLE);
        };
        class SquadList: KPLIB_ui_listRich {
            idc = 101;
            x = SQUAD_LIST_X;
            y = SQUAD_AT(UI_PAD);
            w = UI_W(SQUAD_LIST_W);
            h = UI_H(SQUAD_CONTENT_H - 2 * UI_PAD - 3 * (UI_BTN_H + UI_GAP));
        };
        class ResupplyButton: KPLIB_ui_button {
            idc = 210;
            text = "$STR_RESUPPLY";
            action = "['resupply'] call KPLIB_fnc_player_requestSquadAction";
            x = SQUAD_LIST_X;
            y = SQUAD_AT(SQUAD_CONTENT_H - UI_PAD - 3 * UI_BTN_H - 2 * UI_GAP);
            w = UI_W(SQUAD_LIST_W);
            h = UI_H(UI_BTN_H);
        };
        class RemoveButton: KPLIB_ui_button {
            idc = 211;
            text = "$STR_REMOVE_MEMBER";
            action = "['remove'] call KPLIB_fnc_player_requestSquadAction";
            x = SQUAD_LIST_X;
            y = SQUAD_AT(SQUAD_CONTENT_H - UI_PAD - 2 * UI_BTN_H - 1 * UI_GAP);
            w = UI_W(SQUAD_LIST_W);
            h = UI_H(UI_BTN_H);
        };
        class ReplaceButton: KPLIB_ui_button {
            idc = 212;
            text = "$STR_DEPLOY_ON_MEMBER";
            action = "['deploy'] call KPLIB_fnc_player_requestSquadAction";
            x = SQUAD_LIST_X;
            y = SQUAD_AT(SQUAD_CONTENT_H - UI_PAD - 1 * UI_BTN_H - 0 * UI_GAP);
            w = UI_W(SQUAD_LIST_W);
            h = UI_H(UI_BTN_H);
        };
        class CancelButton: KPLIB_ui_button {
            idc = 214;
            text = "$STR_RECYCLING_CANCEL";
            action = "[] call KPLIB_fnc_player_requestSquadAction";
            x = SQUAD_LIST_X;
            y = SQUAD_AT(SQUAD_CONTENT_H - UI_PAD - 1 * UI_BTN_H - 0 * UI_GAP);
            w = UI_W(SQUAD_HALF_W);
            h = UI_H(UI_BTN_H);
        };
        class ConfirmButton: KPLIB_ui_buttonPrimary {
            idc = 213;
            text = "$STR_CONFIRM";
            action = "[] call KPLIB_fnc_player_confirmSquadAction";
            x = SQUAD_LIST_X + UI_W(SQUAD_HALF_W + UI_GAP);
            y = SQUAD_AT(SQUAD_CONTENT_H - UI_PAD - 1 * UI_BTN_H - 0 * UI_GAP);
            w = UI_W(SQUAD_HALF_W);
            h = UI_H(UI_BTN_H);
        };
        class NameLabel: KPLIB_ui_textName {
            idc = 201;
            x = SQUAD_INFO_X;
            y = SQUAD_AT(UI_PAD);
            w = UI_W(SQUAD_INFO_W);
            h = UI_H(7);
        };
        class ClassLabel: KPLIB_ui_textSmall {
            idc = 202;
            x = SQUAD_INFO_X;
            y = SQUAD_AT(9);
            w = UI_W(SQUAD_INFO_W);
            h = UI_H(UI_ROW);
        };
        class HealthLabel: KPLIB_ui_textRight {
            idc = 203;
            font = UI_FONT_NUMBER;
            x = SQUAD_INFO_X + UI_W(SQUAD_KEY_W);
            y = SQUAD_AT(15);
            w = UI_W(SQUAD_INFO_W - SQUAD_KEY_W);
            h = UI_H(UI_ROW);
        };
        class HealthBar: KPLIB_ui_progress {
            idc = 215;
            x = SQUAD_INFO_X;
            y = SQUAD_AT(20.5);
            w = UI_W(SQUAD_INFO_W);
            h = UI_H(UI_BAR);
        };
        class DistanceLabel: KPLIB_ui_textRight {
            idc = 204;
            x = SQUAD_INFO_X + UI_W(SQUAD_KEY_W);
            y = SQUAD_AT(24);
            w = UI_W(SQUAD_INFO_W - SQUAD_KEY_W);
            h = UI_H(UI_ROW);
        };
        class PrimaryLabel: KPLIB_ui_textRight {
            idc = 205;
            x = SQUAD_INFO_X + UI_W(SQUAD_KEY_W);
            y = SQUAD_AT(29);
            w = UI_W(SQUAD_INFO_W - SQUAD_KEY_W);
            h = UI_H(UI_ROW);
        };
        class PrimaryMagsLabel: KPLIB_ui_textRight {
            idc = 206;
            x = SQUAD_INFO_X + UI_W(SQUAD_KEY_W);
            y = SQUAD_AT(34);
            w = UI_W(SQUAD_INFO_W - SQUAD_KEY_W);
            h = UI_H(UI_ROW);
        };
        class SecondaryLabel: KPLIB_ui_textRight {
            idc = 207;
            x = SQUAD_INFO_X + UI_W(SQUAD_KEY_W);
            y = SQUAD_AT(39);
            w = UI_W(SQUAD_INFO_W - SQUAD_KEY_W);
            h = UI_H(UI_ROW);
        };
        class SecondaryMagsLabel: KPLIB_ui_textRight {
            idc = 208;
            x = SQUAD_INFO_X + UI_W(SQUAD_KEY_W);
            y = SQUAD_AT(44);
            w = UI_W(SQUAD_INFO_W - SQUAD_KEY_W);
            h = UI_H(UI_ROW);
        };
        class VehicleLabel: KPLIB_ui_textRight {
            idc = 209;
            x = SQUAD_INFO_X + UI_W(SQUAD_KEY_W);
            y = SQUAD_AT(49);
            w = UI_W(SQUAD_INFO_W - SQUAD_KEY_W);
            h = UI_H(UI_ROW);
        };
        class DeployMap: KPLIB_ui_map {
            idc = 100;
            x = SQUAD_INFO_X;
            y = SQUAD_AT(56);
            w = UI_W(SQUAD_INFO_W);
            h = UI_H(SQUAD_CONTENT_H - 56 - UI_PAD);
        };
        class PiPZone: KPLIB_ui_picture {
            idc = 333;
            style = ST_PICTURE;
            text = "#(argb,512,512,1)r2t(rtt,0.8)";
            x = SQUAD_VIEW_X;
            y = SQUAD_AT(UI_PAD);
            w = UI_W(SQUAD_VIEW_W);
            h = UI_H(SQUAD_CONTENT_H - 2 * UI_PAD - UI_ROW - UI_GAP);
        };
        class CameraCaption: KPLIB_ui_textSmall {
            idc = 216;
            x = SQUAD_VIEW_X;
            y = SQUAD_AT(SQUAD_CONTENT_H - UI_PAD - UI_ROW);
            w = UI_W(SQUAD_VIEW_W);
            h = UI_H(UI_ROW);
        };
    };
};
