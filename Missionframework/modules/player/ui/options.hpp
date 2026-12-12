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
#define OPTIONS_COLOR_TITLE {"(profileNamespace getVariable ['GUI_BCG_RGB_R', 0.13])", "(profileNamespace getVariable ['GUI_BCG_RGB_G', 0.54])", "(profileNamespace getVariable ['GUI_BCG_RGB_B', 0.21])", "(profileNamespace getVariable ['GUI_BCG_RGB_A', 0.8])"}
#define OPTIONS_COLOR_SECTION {1, 1, 1, 0.1}
#define OPTIONS_COLOR_BACKGROUND {0, 0, 0, 0.7}
#define OPTIONS_COLOR_WARNING {0.8, 0, 0, 0.75}

class KPLIB_player_options {
    idd = OPTIONS_IDD;
    movingEnable = 0;

    class controlsBackground {
        class Title: RscText {
            idc = -1;
            text = "$STR_KPPLM_TITLE";
            x = OPTIONS_X;
            y = OPTIONS_Y;
            w = OPTIONS_W * GRID_W;
            h = OPTIONS_ROW_H * GRID_H;
            colorBackground[] = OPTIONS_COLOR_TITLE;
        };
        class Background: RscText {
            idc = -1;
            x = OPTIONS_X;
            y = OPTIONS_Y + OPTIONS_TITLE_H * GRID_H;
            w = OPTIONS_W * GRID_W;
            h = OPTIONS_CONTENT_H * GRID_H;
            colorBackground[] = OPTIONS_COLOR_BACKGROUND;
        };
    };

    class controls {
        class Content: RscControlsGroupNoScrollbars {
            idc = -1;
            x = OPTIONS_X;
            y = OPTIONS_Y + OPTIONS_TITLE_H * GRID_H;
            w = OPTIONS_W * GRID_W;
            h = OPTIONS_CONTENT_H * GRID_H;

            class controls {
                class PlayerTitle: RscText {
                    idc = -1;
                    text = "$STR_KPPLM_LABELPLAYER";
                    x = OPTIONS_LEFT * GRID_W;
                    y = OPTIONS_ROW(0);
                    w = OPTIONS_COLUMN_W * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                    colorBackground[] = OPTIONS_COLOR_SECTION;
                };
                class RankLabel: RscText {
                    idc = OPTIONS_IDC_RANK_LABEL;
                    text = "$STR_KPPLM_RANK";
                    x = OPTIONS_LEFT * GRID_W;
                    y = OPTIONS_ROW(1);
                    w = 40 * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                };
                class Rank: RankLabel {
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
                class NoRanks: RscText {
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
                class Groups: RscListBox {
                    idc = OPTIONS_IDC_GROUPS;
                    x = OPTIONS_LEFT * GRID_W;
                    y = OPTIONS_ROW(5);
                    w = OPTIONS_COLUMN_W * GRID_W;
                    h = (7 * OPTIONS_ROW_STEP - 1) * GRID_H;
                };
                class Join: RscButtonMenu {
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
                class GroupName: RscEdit {
                    idc = OPTIONS_IDC_GROUP_NAME;
                    x = OPTIONS_LEFT * GRID_W;
                    y = OPTIONS_ROW(13);
                    w = 56 * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                };
                class Rename: RscButtonMenu {
                    idc = OPTIONS_IDC_RENAME;
                    text = "$STR_KPPLM_RENAME";
                    x = (OPTIONS_LEFT + 58) * GRID_W;
                    y = OPTIONS_ROW(13);
                    w = OPTIONS_BUTTON_W * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                    onButtonClick = "[] call KPLIB_fnc_player_renameGroup;";
                };
                class Members: RscCombo {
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
                class ViewFoot: RscEdit {
                    idc = OPTIONS_IDC_VIEW_FOOT;
                    x = OPTIONS_RIGHT * GRID_W;
                    y = OPTIONS_ROW(1);
                    w = 20 * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                };
                class ViewFootLabel: RscText {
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
                class ObjectViewLabel: RscText {
                    idc = -1;
                    text = "$STR_GREUH_OBJECTS";
                    x = OPTIONS_RIGHT * GRID_W;
                    y = OPTIONS_ROW(4);
                    w = 40 * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                };
                class ObjectView: RscXSliderH {
                    idc = OPTIONS_IDC_OBJECT_VIEW;
                    x = (OPTIONS_RIGHT + 42) * GRID_W;
                    y = OPTIONS_ROW(4);
                    w = 28 * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                };
                class ObjectViewValue: RscText {
                    idc = OPTIONS_IDC_OBJECT_VIEW_VALUE;
                    style = ST_RIGHT;
                    x = (OPTIONS_RIGHT + 72) * GRID_W;
                    y = OPTIONS_ROW(4);
                    w = 12 * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                };
                class TargetFpsLabel: RscText {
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
                class Terrain: RscCombo {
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
                class MapMarkers: RscCheckBox {
                    idc = OPTIONS_IDC_MAP_MARKERS;
                    x = OPTIONS_RIGHT * GRID_W;
                    y = OPTIONS_ROW(12);
                    w = OPTIONS_ROW_H * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                };
                class MapMarkersLabel: RscText {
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

                class Apply: RscButtonMenu {
                    idc = -1;
                    text = "$STR_KPPLM_APPLY";
                    x = (OPTIONS_W - 2 * OPTIONS_BUTTON_W - 3) * GRID_W;
                    y = OPTIONS_ROW(15);
                    w = OPTIONS_BUTTON_W * GRID_W;
                    h = OPTIONS_ROW_H * GRID_H;
                    onButtonClick = "[] call KPLIB_fnc_player_saveOptions;";
                };
                class Close: Apply {
                    text = "$STR_DISP_CLOSE";
                    x = (OPTIONS_W - OPTIONS_BUTTON_W - 1) * GRID_W;
                    onButtonClick = "closeDialog 0;";
                };
            };
        };
    };
};
