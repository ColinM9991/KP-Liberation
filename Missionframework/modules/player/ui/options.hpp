/*
    File: options.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Player options dialog with a player card and tabs for group, view, audio and awareness settings.
*/

#include "optionsDefines.hpp"

#define OPTIONS_W 172
#define OPTIONS_CONTENT_H 104
#define OPTIONS_X UI_CENTER_X(OPTIONS_W)
#define OPTIONS_Y UI_CENTER_Y(UI_TITLE + OPTIONS_CONTENT_H)
#define OPTIONS_BODY_Y (OPTIONS_Y + UI_H(UI_TITLE))
#define OPTIONS_BODY_BOTTOM (OPTIONS_BODY_Y + UI_H(OPTIONS_CONTENT_H))
#define OPTIONS_AT(N) (OPTIONS_BODY_Y + UI_H(N))
#define OPTIONS_CARD_X (OPTIONS_X + UI_W(UI_PAD))
#define OPTIONS_CARD_W 50
#define OPTIONS_PAGE_X (OPTIONS_X + UI_W(54))
#define OPTIONS_PAGE_W (OPTIONS_W - 54 - UI_PAD)
#define OPTIONS_TAB_W (OPTIONS_PAGE_W / 5)
#define OPTIONS_PAGE_Y 12
#define OPTIONS_PAGE_H (OPTIONS_CONTENT_H - OPTIONS_PAGE_Y - 3 * UI_PAD - UI_BTN_H)
#define OPTIONS_LABEL_W 34
#define OPTIONS_VALUE_W 18
#define OPTIONS_INPUT_W (OPTIONS_PAGE_W - OPTIONS_LABEL_W - OPTIONS_VALUE_W - 2 * UI_GAP)

class KPLIB_player_options {
    idd = 5700;
    movingEnable = 0;

    class controlsBackground {
        class Title: KPLIB_ui_title {
            text = "$STR_KPPLM_TITLE";
            x = OPTIONS_X;
            y = OPTIONS_Y;
            w = UI_W(OPTIONS_W);
            h = UI_H(UI_TITLE);
        };
        class Background: KPLIB_ui_background {
            x = OPTIONS_X;
            y = OPTIONS_BODY_Y;
            w = UI_W(OPTIONS_W);
            h = UI_H(OPTIONS_CONTENT_H);
        };
        class CardPanel: KPLIB_ui_panel {
            x = OPTIONS_CARD_X;
            y = OPTIONS_AT(UI_PAD);
            w = UI_W(OPTIONS_CARD_W);
            h = UI_H(OPTIONS_CONTENT_H - 2 * UI_PAD);
        };
        class TabLine: KPLIB_ui_line {
            x = OPTIONS_PAGE_X;
            y = OPTIONS_AT(9.6);
            w = UI_W(OPTIONS_PAGE_W);
            h = UI_H(0.2);
        };
    };

    class controls {
        class CloseCross: KPLIB_ui_buttonClose {
            x = OPTIONS_X + UI_W(OPTIONS_W - UI_TITLE);
            y = OPTIONS_Y;
            w = UI_W(UI_TITLE);
            h = UI_H(UI_TITLE);
        };
        class Insignia: KPLIB_ui_picture {
            idc = OPTIONS_IDC_INSIGNIA;
            x = OPTIONS_CARD_X + UI_W((OPTIONS_CARD_W - 14) / 2);
            y = OPTIONS_AT(6);
            w = UI_W(14);
            h = UI_H(14);
        };
        class PlayerName: KPLIB_ui_textName {
            idc = OPTIONS_IDC_PLAYER_NAME;
            style = ST_CENTER;
            x = OPTIONS_CARD_X;
            y = OPTIONS_AT(22);
            w = UI_W(OPTIONS_CARD_W);
            h = UI_H(7);
        };
        class PlayerSub: KPLIB_ui_textSmall {
            idc = OPTIONS_IDC_PLAYER_SUB;
            style = ST_CENTER;
            x = OPTIONS_CARD_X;
            y = OPTIONS_AT(29);
            w = UI_W(OPTIONS_CARD_W);
            h = UI_H(UI_ROW);
        };
        class RankLabel: KPLIB_ui_textMuted {
            idc = OPTIONS_IDC_RANK_LABEL;
            text = "$STR_KPPLM_RANK";
            x = OPTIONS_CARD_X + UI_W(UI_PAD);
            y = OPTIONS_AT(38);
            w = UI_W(22);
            h = UI_H(UI_ROW);
        };
        class Rank: KPLIB_ui_textRight {
            idc = OPTIONS_IDC_RANK;
            x = OPTIONS_CARD_X + UI_W(22);
            y = OPTIONS_AT(38);
            w = UI_W(OPTIONS_CARD_W - 22 - UI_PAD);
            h = UI_H(UI_ROW);
        };
        class ScoreLabel: KPLIB_ui_textMuted {
            idc = OPTIONS_IDC_SCORE_LABEL;
            text = "$STR_KPPLM_SCORE";
            x = OPTIONS_CARD_X + UI_W(UI_PAD);
            y = OPTIONS_AT(44);
            w = UI_W(22);
            h = UI_H(UI_ROW);
        };
        class Score: KPLIB_ui_textRight {
            idc = OPTIONS_IDC_SCORE;
            x = OPTIONS_CARD_X + UI_W(22);
            y = OPTIONS_AT(44);
            w = UI_W(OPTIONS_CARD_W - 22 - UI_PAD);
            h = UI_H(UI_ROW);
        };
        class PlaytimeLabel: KPLIB_ui_textMuted {
            idc = OPTIONS_IDC_PLAYTIME_LABEL;
            text = "$STR_KPPLM_PLAYTIME";
            x = OPTIONS_CARD_X + UI_W(UI_PAD);
            y = OPTIONS_AT(50);
            w = UI_W(22);
            h = UI_H(UI_ROW);
        };
        class Playtime: KPLIB_ui_textRight {
            idc = OPTIONS_IDC_PLAYTIME;
            x = OPTIONS_CARD_X + UI_W(22);
            y = OPTIONS_AT(50);
            w = UI_W(OPTIONS_CARD_W - 22 - UI_PAD);
            h = UI_H(UI_ROW);
        };
        class NoRanks: KPLIB_ui_textSmall {
            idc = OPTIONS_IDC_NO_RANKS;
            text = "$STR_KPPLM_NORANKS";
            style = ST_CENTER + ST_MULTI + ST_NO_RECT;
            x = OPTIONS_CARD_X + UI_W(UI_PAD);
            y = OPTIONS_AT(38);
            w = UI_W(OPTIONS_CARD_W - 2 * UI_PAD);
            h = UI_H(12);
        };
        class Tab0: KPLIB_ui_buttonTab {
            idc = 5760;
            text = "$STR_OPTIONS_TAB_GENERAL";
            onButtonClick = "[ctrlParent (_this select 0), 0] call KPLIB_fnc_player_showOptionsTab;";
            x = OPTIONS_PAGE_X + UI_W(0 * OPTIONS_TAB_W);
            y = OPTIONS_AT(UI_PAD);
            w = UI_W(OPTIONS_TAB_W);
            h = UI_H(UI_BTN_H);
        };
        class Tab1: KPLIB_ui_buttonTab {
            idc = 5761;
            text = "$STR_OPTIONS_TAB_GROUP";
            onButtonClick = "[ctrlParent (_this select 0), 1] call KPLIB_fnc_player_showOptionsTab;";
            x = OPTIONS_PAGE_X + UI_W(1 * OPTIONS_TAB_W);
            y = OPTIONS_AT(UI_PAD);
            w = UI_W(OPTIONS_TAB_W);
            h = UI_H(UI_BTN_H);
        };
        class Tab2: KPLIB_ui_buttonTab {
            idc = 5762;
            text = "$STR_OPTIONS_TAB_VIEW";
            onButtonClick = "[ctrlParent (_this select 0), 2] call KPLIB_fnc_player_showOptionsTab;";
            x = OPTIONS_PAGE_X + UI_W(2 * OPTIONS_TAB_W);
            y = OPTIONS_AT(UI_PAD);
            w = UI_W(OPTIONS_TAB_W);
            h = UI_H(UI_BTN_H);
        };
        class Tab3: KPLIB_ui_buttonTab {
            idc = 5763;
            text = "$STR_OPTIONS_TAB_AUDIO";
            onButtonClick = "[ctrlParent (_this select 0), 3] call KPLIB_fnc_player_showOptionsTab;";
            x = OPTIONS_PAGE_X + UI_W(3 * OPTIONS_TAB_W);
            y = OPTIONS_AT(UI_PAD);
            w = UI_W(OPTIONS_TAB_W);
            h = UI_H(UI_BTN_H);
        };
        class Tab4: KPLIB_ui_buttonTab {
            idc = 5764;
            text = "$STR_OPTIONS_TAB_AWARENESS";
            onButtonClick = "[ctrlParent (_this select 0), 4] call KPLIB_fnc_player_showOptionsTab;";
            x = OPTIONS_PAGE_X + UI_W(4 * OPTIONS_TAB_W);
            y = OPTIONS_AT(UI_PAD);
            w = UI_W(OPTIONS_TAB_W);
            h = UI_H(UI_BTN_H);
        };
        class TabMarker: KPLIB_ui_marker {
            idc = OPTIONS_IDC_TAB_MARKER;
            x = OPTIONS_PAGE_X;
            y = OPTIONS_AT(9);
            w = UI_W(OPTIONS_TAB_W);
            h = UI_H(0.8);
        };
        class PageGeneral: KPLIB_ui_groupNoScrollbars {
            idc = OPTIONS_IDC_PAGE_GENERAL;
            x = OPTIONS_PAGE_X;
            y = OPTIONS_AT(OPTIONS_PAGE_Y);
            w = UI_W(OPTIONS_PAGE_W);
            h = UI_H(OPTIONS_PAGE_H);
            class controls {
                class GroupsTitle: KPLIB_ui_section {
                    text = "$STR_OPTIONS_YOUR_GROUP";
                    x = 0;
                    y = UI_H(0);
                    w = UI_W(OPTIONS_PAGE_W);
                    h = UI_H(UI_ROW);
                };
                class Groups: KPLIB_ui_listRich {
                    idc = OPTIONS_IDC_GROUPS;
                    x = 0;
                    y = UI_H(6);
                    w = UI_W(OPTIONS_PAGE_W);
                    h = UI_H(42);
                };
                class Join: KPLIB_ui_button {
                    text = "$STR_KPPLM_JOIN";
                    onButtonClick = "[] call KPLIB_fnc_player_joinGroup;";
                    x = 0;
                    y = UI_H(49);
                    w = UI_W((OPTIONS_PAGE_W - UI_GAP) / 2);
                    h = UI_H(UI_BTN_H);
                };
                class Create: Join {
                    text = "$STR_OPTIONS_CREATE_GROUP";
                    onButtonClick = "[] call KPLIB_fnc_player_createGroup;";
                    x = UI_W((OPTIONS_PAGE_W + UI_GAP) / 2);
                };
                class DisplayTitle: KPLIB_ui_section {
                    text = "$STR_KPPLM_LABELMISC";
                    x = 0;
                    y = UI_H(58);
                    w = UI_W(OPTIONS_PAGE_W);
                    h = UI_H(UI_ROW);
                };
                class TerrainLabel: KPLIB_ui_text {
                    text = "$STR_KPPLM_TEXTTERRAIN";
                    x = 0;
                    y = UI_H(64);
                    w = UI_W(OPTIONS_LABEL_W);
                    h = UI_H(UI_ROW);
                };
                class Terrain: KPLIB_ui_combo {
                    idc = OPTIONS_IDC_TERRAIN;
                    x = UI_W(OPTIONS_LABEL_W + UI_GAP);
                    y = UI_H(64);
                    w = UI_W(OPTIONS_INPUT_W + OPTIONS_VALUE_W + UI_GAP);
                    h = UI_H(UI_ROW);
                };
                class ThirdPersonLabel: KPLIB_ui_text {
                    text = "$STR_KPPLM_TEXTTPV";
                    x = 0;
                    y = UI_H(70);
                    w = UI_W(OPTIONS_LABEL_W);
                    h = UI_H(UI_ROW);
                };
                class ThirdPerson: KPLIB_ui_combo {
                    idc = OPTIONS_IDC_THIRD_PERSON;
                    x = UI_W(OPTIONS_LABEL_W + UI_GAP);
                    y = UI_H(70);
                    w = UI_W(OPTIONS_INPUT_W + OPTIONS_VALUE_W + UI_GAP);
                    h = UI_H(UI_ROW);
                };
            };
        };
        class PageGroup: KPLIB_ui_groupNoScrollbars {
            idc = OPTIONS_IDC_PAGE_GROUP;
            x = OPTIONS_PAGE_X;
            y = OPTIONS_AT(OPTIONS_PAGE_Y);
            w = UI_W(OPTIONS_PAGE_W);
            h = UI_H(OPTIONS_PAGE_H);
            show = 0;
            class controls {
                class GroupNameTitle: KPLIB_ui_section {
                    text = "$STR_OPTIONS_GROUP_NAME";
                    x = 0;
                    y = UI_H(0);
                    w = UI_W(OPTIONS_PAGE_W);
                    h = UI_H(UI_ROW);
                };
                class GroupName: KPLIB_ui_edit {
                    idc = OPTIONS_IDC_GROUP_NAME;
                    x = 0;
                    y = UI_H(6);
                    w = UI_W(OPTIONS_PAGE_W - UI_BTN_W - UI_GAP);
                    h = UI_H(UI_ROW);
                };
                class Rename: KPLIB_ui_button {
                    idc = OPTIONS_IDC_RENAME;
                    text = "$STR_KPPLM_RENAME";
                    onButtonClick = "[] call KPLIB_fnc_player_renameGroup;";
                    x = UI_W(OPTIONS_PAGE_W - UI_BTN_W);
                    y = UI_H(6);
                    w = UI_W(UI_BTN_W);
                    h = UI_H(UI_ROW);
                };
                class LeaderTitle: KPLIB_ui_section {
                    text = "$STR_OPTIONS_LEADER";
                    x = 0;
                    y = UI_H(14);
                    w = UI_W(OPTIONS_PAGE_W);
                    h = UI_H(UI_ROW);
                };
                class Members: KPLIB_ui_combo {
                    idc = OPTIONS_IDC_MEMBERS;
                    x = 0;
                    y = UI_H(20);
                    w = UI_W(OPTIONS_PAGE_W - UI_BTN_W - UI_GAP);
                    h = UI_H(UI_ROW);
                };
                class Leader: Rename {
                    idc = OPTIONS_IDC_LEADER;
                    text = "$STR_GREUH_LEADER";
                    onButtonClick = "[] call KPLIB_fnc_player_selectGroupLeader;";
                    y = UI_H(20);
                };
            };
        };
        class PageView: KPLIB_ui_groupNoScrollbars {
            idc = OPTIONS_IDC_PAGE_VIEW;
            x = OPTIONS_PAGE_X;
            y = OPTIONS_AT(OPTIONS_PAGE_Y);
            w = UI_W(OPTIONS_PAGE_W);
            h = UI_H(OPTIONS_PAGE_H);
            show = 0;
            class controls {
                class ViewTitle: KPLIB_ui_section {
                    text = "$STR_KPPLM_LABELVIEW";
                    x = 0;
                    y = UI_H(0);
                    w = UI_W(OPTIONS_PAGE_W);
                    h = UI_H(UI_ROW);
                };
                class ViewFootLabel: KPLIB_ui_text {
                    text = "$STR_KPPLM_VIEWFOOT";
                    x = 0;
                    y = UI_H(6);
                    w = UI_W(OPTIONS_LABEL_W);
                    h = UI_H(UI_ROW);
                };
                class ViewFoot: KPLIB_ui_slider {
                    idc = OPTIONS_IDC_VIEW_FOOT;
                    x = UI_W(OPTIONS_LABEL_W + UI_GAP);
                    y = UI_H(6);
                    w = UI_W(OPTIONS_INPUT_W);
                    h = UI_H(UI_ROW);
                };
                class ViewFootValue: KPLIB_ui_textRight {
                    idc = OPTIONS_IDC_VIEW_FOOT_VALUE;
                    x = UI_W(OPTIONS_PAGE_W - OPTIONS_VALUE_W);
                    y = UI_H(6);
                    w = UI_W(OPTIONS_VALUE_W);
                    h = UI_H(UI_ROW);
                };
                class ViewVehicleLabel: KPLIB_ui_text {
                    text = "$STR_KPPLM_VIEWVEHICLE";
                    x = 0;
                    y = UI_H(12);
                    w = UI_W(OPTIONS_LABEL_W);
                    h = UI_H(UI_ROW);
                };
                class ViewVehicle: KPLIB_ui_slider {
                    idc = OPTIONS_IDC_VIEW_VEHICLE;
                    x = UI_W(OPTIONS_LABEL_W + UI_GAP);
                    y = UI_H(12);
                    w = UI_W(OPTIONS_INPUT_W);
                    h = UI_H(UI_ROW);
                };
                class ViewVehicleValue: KPLIB_ui_textRight {
                    idc = OPTIONS_IDC_VIEW_VEHICLE_VALUE;
                    x = UI_W(OPTIONS_PAGE_W - OPTIONS_VALUE_W);
                    y = UI_H(12);
                    w = UI_W(OPTIONS_VALUE_W);
                    h = UI_H(UI_ROW);
                };
                class ViewAirLabel: KPLIB_ui_text {
                    text = "$STR_KPPLM_VIEWAIR";
                    x = 0;
                    y = UI_H(18);
                    w = UI_W(OPTIONS_LABEL_W);
                    h = UI_H(UI_ROW);
                };
                class ViewAir: KPLIB_ui_slider {
                    idc = OPTIONS_IDC_VIEW_AIR;
                    x = UI_W(OPTIONS_LABEL_W + UI_GAP);
                    y = UI_H(18);
                    w = UI_W(OPTIONS_INPUT_W);
                    h = UI_H(UI_ROW);
                };
                class ViewAirValue: KPLIB_ui_textRight {
                    idc = OPTIONS_IDC_VIEW_AIR_VALUE;
                    x = UI_W(OPTIONS_PAGE_W - OPTIONS_VALUE_W);
                    y = UI_H(18);
                    w = UI_W(OPTIONS_VALUE_W);
                    h = UI_H(UI_ROW);
                };
                class ObjectViewLabel: KPLIB_ui_text {
                    text = "$STR_GREUH_OBJECTS";
                    x = 0;
                    y = UI_H(24);
                    w = UI_W(OPTIONS_LABEL_W);
                    h = UI_H(UI_ROW);
                };
                class ObjectView: KPLIB_ui_slider {
                    idc = OPTIONS_IDC_OBJECT_VIEW;
                    x = UI_W(OPTIONS_LABEL_W + UI_GAP);
                    y = UI_H(24);
                    w = UI_W(OPTIONS_INPUT_W);
                    h = UI_H(UI_ROW);
                };
                class ObjectViewValue: KPLIB_ui_textRight {
                    idc = OPTIONS_IDC_OBJECT_VIEW_VALUE;
                    x = UI_W(OPTIONS_PAGE_W - OPTIONS_VALUE_W);
                    y = UI_H(24);
                    w = UI_W(OPTIONS_VALUE_W);
                    h = UI_H(UI_ROW);
                };
                class FpsTitle: KPLIB_ui_section {
                    text = "$STR_OPTIONS_PERFORMANCE";
                    x = 0;
                    y = UI_H(32);
                    w = UI_W(OPTIONS_PAGE_W);
                    h = UI_H(UI_ROW);
                };
                class TargetFpsLabel: KPLIB_ui_text {
                    text = "$STR_OPTIONS_KEEP_FPS";
                    tooltip = "$STR_GREUH_ADJUST_VIEW_DISTANCE_TO_KEEP_FPS_ABOVE";
                    x = 0;
                    y = UI_H(38);
                    w = UI_W(OPTIONS_PAGE_W - OPTIONS_VALUE_W - UI_GAP);
                    h = UI_H(UI_ROW);
                };
                class TargetFps: KPLIB_ui_edit {
                    idc = OPTIONS_IDC_TARGET_FPS;
                    style = ST_RIGHT;
                    x = UI_W(OPTIONS_PAGE_W - OPTIONS_VALUE_W);
                    y = UI_H(38);
                    w = UI_W(OPTIONS_VALUE_W);
                    h = UI_H(UI_ROW);
                };
            };
        };
        class PageAudio: KPLIB_ui_groupNoScrollbars {
            idc = OPTIONS_IDC_PAGE_AUDIO;
            x = OPTIONS_PAGE_X;
            y = OPTIONS_AT(OPTIONS_PAGE_Y);
            w = UI_W(OPTIONS_PAGE_W);
            h = UI_H(OPTIONS_PAGE_H);
            show = 0;
            class controls {
                class AudioTitle: KPLIB_ui_section {
                    text = "$STR_OPTIONS_TAB_AUDIO";
                    x = 0;
                    y = UI_H(0);
                    w = UI_W(OPTIONS_PAGE_W);
                    h = UI_H(UI_ROW);
                };
                class RadioLabel: KPLIB_ui_text {
                    text = "$STR_KPPLM_TEXTRADIO";
                    x = 0;
                    y = UI_H(6);
                    w = UI_W(OPTIONS_LABEL_W);
                    h = UI_H(UI_ROW);
                };
                class Radio: KPLIB_ui_combo {
                    idc = OPTIONS_IDC_RADIO;
                    x = UI_W(OPTIONS_LABEL_W + UI_GAP);
                    y = UI_H(6);
                    w = UI_W(OPTIONS_INPUT_W + OPTIONS_VALUE_W + UI_GAP);
                    h = UI_H(UI_ROW);
                };
                class VolumeLabel: KPLIB_ui_text {
                    text = "$STR_KPPLM_TEXTSOUND";
                    x = 0;
                    y = UI_H(12);
                    w = UI_W(OPTIONS_LABEL_W);
                    h = UI_H(UI_ROW);
                };
                class Volume: KPLIB_ui_slider {
                    idc = OPTIONS_IDC_VOLUME;
                    x = UI_W(OPTIONS_LABEL_W + UI_GAP);
                    y = UI_H(12);
                    w = UI_W(OPTIONS_INPUT_W);
                    h = UI_H(UI_ROW);
                };
                class VolumeValue: KPLIB_ui_textRight {
                    idc = OPTIONS_IDC_VOLUME_VALUE;
                    x = UI_W(OPTIONS_PAGE_W - OPTIONS_VALUE_W);
                    y = UI_H(12);
                    w = UI_W(OPTIONS_VALUE_W);
                    h = UI_H(UI_ROW);
                };
            };
        };
        class PageAwareness: KPLIB_ui_groupNoScrollbars {
            idc = OPTIONS_IDC_PAGE_AWARENESS;
            x = OPTIONS_PAGE_X;
            y = OPTIONS_AT(OPTIONS_PAGE_Y);
            w = UI_W(OPTIONS_PAGE_W);
            h = UI_H(OPTIONS_PAGE_H);
            show = 0;
            class controls {
                class AwarenessTitle: KPLIB_ui_section {
                    text = "$STR_GREUH_PLATOON_SQUAD_AWARENESS";
                    x = 0;
                    y = UI_H(0);
                    w = UI_W(OPTIONS_PAGE_W);
                    h = UI_H(UI_ROW);
                };
                class MapMarkers: KPLIB_ui_checkbox {
                    idc = OPTIONS_IDC_MAP_MARKERS;
                    x = 0;
                    y = UI_H(6);
                    w = UI_W(UI_ROW);
                    h = UI_H(UI_ROW);
                };
                class MapMarkersLabel: KPLIB_ui_text {
                    text = "$STR_GREUH_SHOW_TEAMMATES_ON_MAP";
                    x = UI_W(UI_ROW + UI_GAP);
                    y = UI_H(6);
                    w = UI_W(OPTIONS_PAGE_W - UI_ROW - UI_GAP);
                    h = UI_H(UI_ROW);
                };
                class GroupOverlay: KPLIB_ui_checkbox {
                    idc = OPTIONS_IDC_GROUP_OVERLAY;
                    x = 0;
                    y = UI_H(12);
                    w = UI_W(UI_ROW);
                    h = UI_H(UI_ROW);
                };
                class GroupOverlayLabel: KPLIB_ui_text {
                    text = "$STR_GREUH_SHOW_PLATOON_OVERLAY";
                    x = UI_W(UI_ROW + UI_GAP);
                    y = UI_H(12);
                    w = UI_W(OPTIONS_PAGE_W - UI_ROW - UI_GAP);
                    h = UI_H(UI_ROW);
                };
                class NameTags: KPLIB_ui_checkbox {
                    idc = OPTIONS_IDC_NAME_TAGS;
                    x = 0;
                    y = UI_H(18);
                    w = UI_W(UI_ROW);
                    h = UI_H(UI_ROW);
                };
                class NameTagsLabel: KPLIB_ui_text {
                    text = "$STR_GREUH_SHOW_PLAYER_NAMETAGS";
                    x = UI_W(UI_ROW + UI_GAP);
                    y = UI_H(18);
                    w = UI_W(OPTIONS_PAGE_W - UI_ROW - UI_GAP);
                    h = UI_H(UI_ROW);
                };
            };
        };
        class Close: KPLIB_ui_button {
            text = "$STR_DISP_CLOSE";
            onButtonClick = "closeDialog 0;";
            x = UI_BTN_X(OPTIONS_X, OPTIONS_W, 1);
            y = UI_BTN_Y(OPTIONS_BODY_BOTTOM);
            w = UI_W(UI_BTN_W);
            h = UI_H(UI_BTN_H);
        };
        class Apply: KPLIB_ui_buttonPrimary {
            text = "$STR_KPPLM_APPLY";
            onButtonClick = "[] call KPLIB_fnc_player_saveOptions;";
            x = UI_BTN_X(OPTIONS_X, OPTIONS_W, 0);
            y = UI_BTN_Y(OPTIONS_BODY_BOTTOM);
            w = UI_W(UI_BTN_W);
            h = UI_H(UI_BTN_H);
        };
    };
};
