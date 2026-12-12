/*
    File: options.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Player options dialog: player information, group management, view distance, sound and awareness settings.
*/

#include "optionsDefines.hpp"

#define OPTIONS_W 172
#define OPTIONS_ROWS 16
#define OPTIONS_ROW_H 5
#define OPTIONS_ROW_STEP 6
#define OPTIONS_TITLE_H 6
#define OPTIONS_CONTENT_H (1 + OPTIONS_ROWS * OPTIONS_ROW_STEP)
#define OPTIONS_X (safeZoneX + (safeZoneW - OPTIONS_W * GRID_W) / 2)
#define OPTIONS_Y (safeZoneY + (safeZoneH - (OPTIONS_TITLE_H + OPTIONS_CONTENT_H) * GRID_H) / 2)
#define OPTIONS_ROW(INDEX) ((1 + (INDEX) * OPTIONS_ROW_STEP) * GRID_H)
#define OPTIONS_LEFT 1
#define OPTIONS_RIGHT 87
#define OPTIONS_COLUMN_W 84
#define OPTIONS_BUTTON_W 26
#define OPTIONS_COLOR_WARNING {0.8, 0, 0, 0.75}

class KPLIB_player_options {
    idd = OPTIONS_IDD;
    movingEnable = 0;

    class controlsBackground {
        class Title: KPLIB_ui_title {
            idc = -1;
            text = "$STR_KPPLM_TITLE";
            x = OPTIONS_X;
            y = OPTIONS_Y;
            w = OPTIONS_W * GRID_W;
            h = OPTIONS_TITLE_H * GRID_H;
        };
        class Background: KPLIB_ui_background {
            idc = -1;
            x = OPTIONS_X;
            y = OPTIONS_Y + OPTIONS_TITLE_H * GRID_H;
            w = OPTIONS_W * GRID_W;
            h = OPTIONS_CONTENT_H * GRID_H;
        };
    };

    class controls {
        class CloseCross: KPLIB_ui_buttonClose {
            x = OPTIONS_X + (OPTIONS_W - OPTIONS_TITLE_H) * GRID_W;
            y = OPTIONS_Y;
            w = OPTIONS_TITLE_H * GRID_W;
            h = OPTIONS_TITLE_H * GRID_H;
        };
        class Content: KPLIB_ui_groupNoScrollbars {
            idc = -1;
            x = OPTIONS_X;
            y = OPTIONS_Y + OPTIONS_TITLE_H * GRID_H;
            w = OPTIONS_W * GRID_W;
            h = OPTIONS_CONTENT_H * GRID_H;

            class controls {
                class PlayerTitle: KPLIB_ui_section {
                    idc = -1;
                    text = "$STR_KPPLM_LABELPLAYER";
                    x = OPTIONS_LEFT * GRID_W;
                    y = OPTIONS_ROW(0);
                    w = OPTIONS_COLUMN_W * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                };
                class RankLabel: KPLIB_ui_textMuted {
                    idc = OPTIONS_IDC_RANK_LABEL;
                    text = "$STR_KPPLM_RANK";
                    x = OPTIONS_LEFT * GRID_W;
                    y = OPTIONS_ROW(1);
                    w = 40 * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                };
                class Rank: RankLabel {
                    colorText[] = {1, 1, 1, 1};
                    idc = OPTIONS_IDC_RANK;
                    text = "";
                    x = (OPTIONS_LEFT + 42) * GRID_W;
                    w = 42 * GRID_W;
                };
                class ScoreLabel: RankLabel {
                    idc = OPTIONS_IDC_SCORE_LABEL;
                    text = "$STR_KPPLM_SCORE";
                    y = OPTIONS_ROW(2);
                };
                class Score: Rank {
                    idc = OPTIONS_IDC_SCORE;
                    y = OPTIONS_ROW(2);
                };
                class PlaytimeLabel: RankLabel {
                    idc = OPTIONS_IDC_PLAYTIME_LABEL;
                    text = "$STR_KPPLM_PLAYTIME";
                    y = OPTIONS_ROW(3);
                };
                class Playtime: Rank {
                    idc = OPTIONS_IDC_PLAYTIME;
                    y = OPTIONS_ROW(3);
                };
                class NoRanks: KPLIB_ui_textCenter {
                    idc = OPTIONS_IDC_NO_RANKS;
                    style = ST_CENTER;
                    text = "$STR_KPPLM_NORANKS";
                    x = OPTIONS_LEFT * GRID_W;
                    y = OPTIONS_ROW(2);
                    w = OPTIONS_COLUMN_W * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                    colorText[] = OPTIONS_COLOR_WARNING;
                };

                class GroupsTitle: PlayerTitle {
                    text = "$STR_KPPLM_LABELGROUPS";
                    y = OPTIONS_ROW(4);
                };
                class Groups: KPLIB_ui_listbox {
                    idc = OPTIONS_IDC_GROUPS;
                    x = OPTIONS_LEFT * GRID_W;
                    y = OPTIONS_ROW(5);
                    w = OPTIONS_COLUMN_W * GRID_W;
                    h = (7 * OPTIONS_ROW_STEP - 1) * GRID_H;
                };
                class Join: KPLIB_ui_button {
                    idc = -1;
                    text = "$STR_KPPLM_JOIN";
                    x = OPTIONS_LEFT * GRID_W;
                    y = OPTIONS_ROW(12);
                    w = 41 * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                    onButtonClick = "[] call KPLIB_fnc_player_joinGroup;";
                };
                class Create: Join {
                    text = "$STR_KPPLM_CREATE";
                    x = (OPTIONS_LEFT + 43) * GRID_W;
                    onButtonClick = "[] call KPLIB_fnc_player_createGroup;";
                };
                class GroupName: KPLIB_ui_edit {
                    idc = OPTIONS_IDC_GROUP_NAME;
                    x = OPTIONS_LEFT * GRID_W;
                    y = OPTIONS_ROW(13);
                    w = 56 * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                };
                class Rename: KPLIB_ui_button {
                    idc = OPTIONS_IDC_RENAME;
                    text = "$STR_KPPLM_RENAME";
                    x = (OPTIONS_LEFT + 58) * GRID_W;
                    y = OPTIONS_ROW(13);
                    w = OPTIONS_BUTTON_W * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                    onButtonClick = "[] call KPLIB_fnc_player_renameGroup;";
                };
                class Members: KPLIB_ui_combo {
                    idc = OPTIONS_IDC_MEMBERS;
                    x = OPTIONS_LEFT * GRID_W;
                    y = OPTIONS_ROW(14);
                    w = 56 * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                };
                class Leader: Rename {
                    idc = OPTIONS_IDC_LEADER;
                    text = "$STR_GREUH_LEADER";
                    y = OPTIONS_ROW(14);
                    onButtonClick = "[] call KPLIB_fnc_player_selectGroupLeader;";
                };

                class ViewTitle: PlayerTitle {
                    text = "$STR_KPPLM_LABELVIEW";
                    x = OPTIONS_RIGHT * GRID_W;
                };
                class ViewFoot: KPLIB_ui_edit {
                    idc = OPTIONS_IDC_VIEW_FOOT;
                    x = OPTIONS_RIGHT * GRID_W;
                    y = OPTIONS_ROW(1);
                    w = 20 * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                };
                class ViewFootLabel: KPLIB_ui_text {
                    idc = -1;
                    text = "$STR_KPPLM_VIEWFOOT";
                    x = (OPTIONS_RIGHT + 22) * GRID_W;
                    y = OPTIONS_ROW(1);
                    w = 62 * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                };
                class ViewVehicle: ViewFoot {
                    idc = OPTIONS_IDC_VIEW_VEHICLE;
                    y = OPTIONS_ROW(2);
                };
                class ViewVehicleLabel: ViewFootLabel {
                    text = "$STR_KPPLM_VIEWVEHICLE";
                    y = OPTIONS_ROW(2);
                };
                class ViewAir: ViewFoot {
                    idc = OPTIONS_IDC_VIEW_AIR;
                    y = OPTIONS_ROW(3);
                };
                class ViewAirLabel: ViewFootLabel {
                    text = "$STR_KPPLM_VIEWAIR";
                    y = OPTIONS_ROW(3);
                };
                class ObjectViewLabel: KPLIB_ui_text {
                    idc = -1;
                    text = "$STR_GREUH_OBJECTS";
                    x = OPTIONS_RIGHT * GRID_W;
                    y = OPTIONS_ROW(4);
                    w = 40 * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                };
                class ObjectView: KPLIB_ui_slider {
                    idc = OPTIONS_IDC_OBJECT_VIEW;
                    x = (OPTIONS_RIGHT + 42) * GRID_W;
                    y = OPTIONS_ROW(4);
                    w = 28 * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                };
                class ObjectViewValue: KPLIB_ui_text {
                    idc = OPTIONS_IDC_OBJECT_VIEW_VALUE;
                    style = ST_RIGHT;
                    x = (OPTIONS_RIGHT + 72) * GRID_W;
                    y = OPTIONS_ROW(4);
                    w = 12 * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                };
                class TargetFpsLabel: KPLIB_ui_text {
                    idc = -1;
                    text = "$STR_GREUH_ADJUST_VIEW_DISTANCE_TO_KEEP_FPS_ABOVE";
                    x = OPTIONS_RIGHT * GRID_W;
                    y = OPTIONS_ROW(5);
                    w = 62 * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                };
                class TargetFps: ViewFoot {
                    idc = OPTIONS_IDC_TARGET_FPS;
                    x = (OPTIONS_RIGHT + 64) * GRID_W;
                    y = OPTIONS_ROW(5);
                };

                class MiscTitle: ViewTitle {
                    text = "$STR_KPPLM_LABELMISC";
                    y = OPTIONS_ROW(6);
                };
                class TerrainLabel: ObjectViewLabel {
                    text = "$STR_KPPLM_TEXTTERRAIN";
                    y = OPTIONS_ROW(7);
                };
                class Terrain: KPLIB_ui_combo {
                    idc = OPTIONS_IDC_TERRAIN;
                    x = (OPTIONS_RIGHT + 42) * GRID_W;
                    y = OPTIONS_ROW(7);
                    w = 42 * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                };
                class ThirdPersonLabel: ObjectViewLabel {
                    text = "$STR_KPPLM_TEXTTPV";
                    y = OPTIONS_ROW(8);
                };
                class ThirdPerson: Terrain {
                    idc = OPTIONS_IDC_THIRD_PERSON;
                    y = OPTIONS_ROW(8);
                };
                class RadioLabel: ObjectViewLabel {
                    text = "$STR_KPPLM_TEXTRADIO";
                    y = OPTIONS_ROW(9);
                };
                class Radio: Terrain {
                    idc = OPTIONS_IDC_RADIO;
                    y = OPTIONS_ROW(9);
                };
                class VolumeLabel: ObjectViewLabel {
                    text = "$STR_KPPLM_TEXTSOUND";
                    y = OPTIONS_ROW(10);
                };
                class Volume: ObjectView {
                    idc = OPTIONS_IDC_VOLUME;
                    y = OPTIONS_ROW(10);
                    tooltip = "$STR_KPPLM_TTSOUND";
                };
                class VolumeValue: ObjectViewValue {
                    idc = OPTIONS_IDC_VOLUME_VALUE;
                    y = OPTIONS_ROW(10);
                };

                class AwarenessTitle: ViewTitle {
                    text = "$STR_GREUH_PLATOON_SQUAD_AWARENESS";
                    y = OPTIONS_ROW(11);
                };
                class MapMarkers: KPLIB_ui_checkbox {
                    idc = OPTIONS_IDC_MAP_MARKERS;
                    x = OPTIONS_RIGHT * GRID_W;
                    y = OPTIONS_ROW(12);
                    w = OPTIONS_ROW_H * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                };
                class MapMarkersLabel: KPLIB_ui_text {
                    idc = -1;
                    text = "$STR_GREUH_SHOW_TEAMMATES_ON_MAP";
                    x = (OPTIONS_RIGHT + 7) * GRID_W;
                    y = OPTIONS_ROW(12);
                    w = 77 * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                };
                class GroupOverlay: MapMarkers {
                    idc = OPTIONS_IDC_GROUP_OVERLAY;
                    y = OPTIONS_ROW(13);
                };
                class GroupOverlayLabel: MapMarkersLabel {
                    text = "$STR_GREUH_SHOW_PLATOON_OVERLAY";
                    y = OPTIONS_ROW(13);
                };
                class NameTags: MapMarkers {
                    idc = OPTIONS_IDC_NAME_TAGS;
                    y = OPTIONS_ROW(14);
                };
                class NameTagsLabel: MapMarkersLabel {
                    text = "$STR_GREUH_SHOW_PLAYER_NAMETAGS";
                    y = OPTIONS_ROW(14);
                };

                class Apply: KPLIB_ui_buttonPrimary {
                    idc = -1;
                    text = "$STR_KPPLM_APPLY";
                    x = (OPTIONS_W - 2 * OPTIONS_BUTTON_W - 3) * GRID_W;
                    y = OPTIONS_ROW(15);
                    w = OPTIONS_BUTTON_W * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                    onButtonClick = "[] call KPLIB_fnc_player_saveOptions;";
                };
                class Close: KPLIB_ui_button {
                    idc = -1;
                    text = "$STR_DISP_CLOSE";
                    y = OPTIONS_ROW(15);
                    w = OPTIONS_BUTTON_W * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                    x = (OPTIONS_W - OPTIONS_BUTTON_W - 1) * GRID_W;
                    onButtonClick = "closeDialog 0;";
                };
            };
        };
    };
};
