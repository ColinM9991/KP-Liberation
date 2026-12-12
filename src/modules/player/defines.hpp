/*
    File: defines.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        State accessors and constants for the player module.
*/

#define SVAR(var, val) (KPLIB_playerLogic set [#var, val])
#define GVAR(var) (KPLIB_playerLogic get #var)

#define STATE_INTERVAL 1
#define STATE_NO_FOB_DISTANCE 99999
#define STATE_STARTBASE_SAFE_RADIUS 1000
#define STATE_STARTBASE_NEAR_RADIUS 200
#define STATE_ARSENAL_RADIUS 5
#define STATE_MOBILE_RESPAWN_RADIUS 10
#define STATE_PRODUCTION_RADIUS 100

#define RESPAWN_LOADOUT_DELAY 4
#define RESPAWN_BASIC_ITEMS ["ItemMap", "ItemCompass", "ItemWatch", "ItemRadio"]
#define AIM_COEF_WITHOUT_SWAY 0.1

#define DEPLOY_IDD 5201
#define DEPLOY_IDC_FRAME 198
#define DEPLOY_IDC_LIST 201
#define DEPLOY_IDC_BUTTON 202
#define DEPLOY_IDC_LOADOUTS 203
#define DEPLOY_IDC_MAP 251
#define DEPLOY_IDC_STATUS 204
#define DEPLOY_TRIGGER_RADIUS 50
#define DEPLOY_REFRESH_INTERVAL 1
#define DEPLOY_ENTRY_NAME 0
#define DEPLOY_ENTRY_POSITION 1
#define DEPLOY_ENTRY_VEHICLE 2
#define DEPLOY_ENTRY_RESUME 3
#define DEPLOY_ENTRY_LABEL 4
#define DEPLOY_ENTRY_SUB 5
#define DEPLOY_ENTRY_ICON 6
#define DEPLOY_NEARBY_RADIUS 200
#define DEPLOY_TOWN_RADIUS 5000
#define DEPLOY_TOWN_TYPES ["NameCityCapital", "NameCity", "NameVillage", "NameLocal"]
#define DEPLOY_SCATTER 5
#define DEPLOY_VEHICLE_DISTANCE 5
#define DEPLOY_VEHICLE_SCATTER 3
#define DEPLOY_MAP_ZOOM 0.3
#define DEPLOY_PREVIEW_OFFSET_X -70
#define DEPLOY_PREVIEW_FOB [120, 120, 35]
#define DEPLOY_PREVIEW_BASE [200, 300, 30]
#define DEPLOY_PREVIEW_TIME 90
#define DEPLOY_COOLDOWN_HINT_DURATION 12

#define DEPLOY_CAMERA_START [0, 500, 3000]
#define DEPLOY_CAMERA_PATH [[[0, 500, 250], 0.5], [[0, 450, 225], 1.75], [[0, 100, 40], 0.25], [[0, 80, 30], 1.75], [[0, 8, 2.8], 0.25], [[0, 6, 2.25], 1.75], [[0, 0.4, 1.75], 1]]
#define DEPLOY_INFO_DELAY 0.5
#define DEPLOY_INFO_SECTOR_RADIUS 2000

#define RESUME_FLOOR_ABOVE 0.5
#define RESUME_FLOOR_BELOW 2

#define HALO_IDD 5203
#define HALO_IDC_JUMP 202
#define HALO_IDC_HINT 203
#define HALO_SCATTER 250
#define HALO_HEIGHT_SCATTER 200
#define HALO_JUMP_DELAY 2
#define HALO_HUD_DELAY 4
#define HALO_BACKPACK_DELAY 2
#define HALO_PARACHUTE "B_Parachute"

#define MENU_IDD 5651
#define INTRO_FIRST_TITLE_DELAY 1
#define INTRO_SECOND_TITLE_DELAY 6.5
#define INTRO_MENU_DELAY 16.5

#define HOWTO_IDD 5353
#define HOWTO_IDC_LIST 513
#define HOWTO_IDC_TITLE 514
#define HOWTO_IDC_TEXT 515
#define HOWTO_IDC_CHAPTER 516
#define HOWTO_IDC_PREVIOUS 517
#define HOWTO_IDC_NEXT 518
#define HOWTO_PAGES 10

#define CINEMATIC_FIRST_SHOT [[-60, 350, 5], [-60, -230, 5], 0.5, 0.5]
#define CINEMATIC_FIRST_SHOT_TIME 18
#define CINEMATIC_SHOT_TIME 10
#define CINEMATIC_SHOT_TIME_HOWTO 20
#define CINEMATIC_POINTER_HEIGHT 7
#define CINEMATIC_TARGET_RADIUS 100
#define CINEMATIC_WATER_LIFT 25
#define CINEMATIC_TERRAIN_LIFT 30
#define CINEMATIC_FOB_SHOTS 2
#define CINEMATIC_SECTOR_SHOTS 5
#define CINEMATIC_PLAYER_SHOTS 3
#define CINEMATIC_RESPAWN_RADIUS 100
#define CINEMATIC_PLACE_RADIUS 300
#define CINEMATIC_INFO_DURATION 6
#define DEPLOY_BASE_NAME "Operation Base"
#define GEAR_HINT_DURATION 6

#define ARSENAL_IDD 5251
#define ARSENAL_IDC_LIST 201
#define ARSENAL_IDC_LOAD 202
#define ARSENAL_IDC_PLAYERS 203
#define ARSENAL_IDC_COPY 204
#define ARSENAL_IDC_SEARCH 205

#define SQUAD_IDD 5155
#define SQUAD_IDC_MAP 100
#define SQUAD_IDC_LIST 101
#define SQUAD_IDC_NAME 201
#define SQUAD_IDC_CLASS 202
#define SQUAD_IDC_HEALTH 203
#define SQUAD_IDC_DISTANCE 204
#define SQUAD_IDC_PRIMARY 205
#define SQUAD_IDC_PRIMARY_AMMO 206
#define SQUAD_IDC_SECONDARY 207
#define SQUAD_IDC_SECONDARY_AMMO 208
#define SQUAD_IDC_VEHICLE 209
#define SQUAD_IDC_INFO [201, 202, 203, 204, 205, 206, 207, 208, 209, 216]
#define SQUAD_IDC_RESUPPLY 210
#define SQUAD_IDC_REMOVE 211
#define SQUAD_IDC_DEPLOY 212
#define SQUAD_IDC_CONFIRM 213
#define SQUAD_IDC_CANCEL 214
#define SQUAD_IDC_HEALTH_BAR 215
#define SQUAD_IDC_CAPTION 216
#define SQUAD_REFRESH_INTERVAL 1
#define SQUAD_MAP_ZOOM 0.3
#define SQUAD_CAMERA_UNIT [0, 0.25, 0.05]
#define SQUAD_TARGET_UNIT [0, 10, 0.05]
#define SQUAD_CAMERA_VEHICLE [0, 0, 2]
#define SQUAD_TARGET_VEHICLE [0, 20, 2]
#define SQUAD_RESUPPLY_FOB_RADIUS 100
#define SQUAD_RESUPPLY_SOURCE_RADIUS 30
#define SQUAD_SWAP_DAMAGE_THRESHOLD 0.4
#define SQUAD_SWAP_DAMAGE_LIMIT 0.7
#define TUTORIAL_INTERVAL 1
#define TUTORIAL_OFFER_DELAY 4
#define TUTORIAL_OFFER_DELAY_CINEMATIC 10
#define TUTORIAL_END_DIALOG_DELAY 5
#define TUTORIAL_CARE_DELAY 15
#define TUTORIAL_FOB_BOX_RADIUS 10
#define TUTORIAL_START_CRATES 6
#define TUTORIAL_FACTORY_RADIUS 10000
#define TUTORIAL_FACTORY_COUNT 3
#define TUTORIAL_PRISONER_RADIUS 250
#define TUTORIAL_WOUNDED_RADIUS 25
#define TUTORIAL_WOUNDED_DAMAGE 0.4
#define TUTORIAL_DELIVERY_TASK (["KPLIB_Tasks_Tutorial_Fob_01a", "KPLIB_Tasks_Tutorial_Fob_01b"] select KPLIB_param_fobVehicle)
#define GROUP_ICON_INTERVAL 5
#define GROUP_ICON_RESPAWN_RADIUS 100
#define GROUP_ICON_STARTBASE_RADIUS 500
#define GROUP_ICON_REFRESH_TICKS 15
#define GROUP_ICON_SIZES ["group_0", "group_1", "group_2", "group_3"]
#define GROUP_ICON_SIZE_STEPS [2, 6, 10]
#define GROUP_ICON_COLOR_PLAYER [0.8, 0.8, 0, 1]
#define GROUP_ICON_COLOR_AI [0, 0.3, 0.8, 1]
#define TEAM_COLOR_INTERVAL 5

#define END_SCREEN_START_DELAY 20
#define END_SCREEN_PAGE_DELAY 6
#define END_SCREEN_IDC_PLAYTIME 690
#define END_SCREEN_IDC_PAGE 691
#define END_SCREEN_IDC_TILE 700
#define END_SCREEN_IDC_ICON 710
#define END_SCREEN_IDC_VALUE 720
#define END_SCREEN_IDC_LABEL 730
#define END_SCREEN_TILES 6
#define END_SCREEN_PAGE_ICONS [UI_ICON_KILLED, UI_ICON_UNITS, UI_ICON_CIVILIANS, UI_ICON_TRUCK, UI_ICON_SUPPLIES, UI_ICON_FOB, UI_ICON_ALERT]
#define END_SCREEN_PAGES [\
    [["STR_STATS_OPFOR_K_INF", "stats_opfor_soldiers_killed"], ["STR_STATS_OPFOR_K_INF_PL", "stats_opfor_killed_by_players"],\
     ["STR_STATS_OPFOR_K_VEH", "stats_opfor_vehicles_killed"], ["STR_STATS_OPFOR_K_VEH_PL", "stats_opfor_vehicles_killed_by_players"]],\
    [["STR_STATS_BLUFOR_B_INF", "stats_blufor_soldiers_recruited"], ["STR_STATS_BLUFOR_K_INF", "stats_blufor_soldiers_killed"],\
     ["STR_STATS_BLUFOR_B_VEH", "stats_blufor_vehicles_built"], ["STR_STATS_BLUFOR_K_VEH", "stats_blufor_vehicles_killed"],\
     ["STR_STATS_BLUFOR_K_PL", "stats_player_deaths"], ["STR_STATS_BLUFOR_TK", "stats_blufor_teamkills"]],\
    [["STR_STATS_GUE_K_INF", "stats_resistance_killed"], ["STR_STATS_GUE_TK_INF", "stats_resistance_teamkills"],\
     ["STR_STATS_GUE_TK_INF_PL", "stats_resistance_teamkills_by_players"], ["STR_STATS_CIV_K_INF", "stats_civilians_killed"],\
     ["STR_STATS_CIV_K_INF_PL", "stats_civilians_killed_by_players"], ["STR_STATS_CIV_B_INF", "stats_civilians_healed"]],\
    [["STR_STATS_CIV_K_VEH", "stats_civilian_vehicles_killed"], ["STR_STATS_CIV_K_VEH_PL", "stats_civilian_vehicles_killed_by_players"],\
     ["STR_STATS_CIV_S_VEH", "stats_civilian_vehicles_seized"], ["STR_STATS_CIV_K_BUILDINGS", "stats_civilian_buildings_destroyed"],\
     ["STR_STATS_VEH_RECYCLED", "stats_vehicles_recycled"]],\
    [["STR_STATS_PROD_AMMO", "stats_ammo_produced"], ["STR_STATS_SPENT_AMMO", "stats_ammo_spent"],\
     ["STR_STATS_PROD_FUEL", "stats_fuel_produced"], ["STR_STATS_SPENT_FUEL", "stats_fuel_spent"],\
     ["STR_STATS_PROD_SUPPLY", "stats_supplies_produced"], ["STR_STATS_SPENT_SUPPLY", "stats_supplies_spent"]],\
    [["STR_STATS_SECTORS_CAPTURED", "stats_sectors_liberated"], ["STR_STATS_SECTORS_LOST", "stats_sectors_lost"],\
     ["STR_STATS_FOBS_BUILT", "stats_fobs_built"], ["STR_STATS_FOBS_LOST", "stats_fobs_lost"],\
     ["STR_STATS_SIDEMISSIONS", "stats_secondary_objectives"], ["STR_STATS_PRISONERS", "stats_prisoners_captured"]],\
    [["STR_STATS_BATTLEGROUPS", "stats_hostile_battlegroups"], ["STR_STATS_REINFORCEMENTS", "stats_reinforcements_called"],\
     ["STR_STATS_COMBATREADINESS", "stats_readiness_earned"], ["STR_STATS_IEDS", "stats_ieds_detonated"],\
     ["STR_STATS_POTATO", "stats_potato_respawns"], ["STR_STATS_RABBITS", "stats_rabbits_killed"]]\
]
#include "ui\optionsDefines.hpp"
#include "..\core\ui\style.hpp"

#define OPTIONS_PROFILE_KEY "KPLIB_player_options"
#define OPTIONS_LEGACY_KEY_KP "KPPLM_Settings"
#define OPTIONS_LEGACY_KEY_GREUH "GREUH_OPTIONS_PROFILE"
#define OPTIONS_ACTION_PRIORITY -1000
#define OPTIONS_REFRESH_INTERVAL 0.5
#define OPTIONS_VIEW_MIN 300
#define OPTIONS_VIEW_MAX 40000
#define OPTIONS_VIEW_STEP 100
#define OPTIONS_FPS_MAX 240
#define OPTIONS_OBJECT_VIEW_MIN 30
#define OPTIONS_OBJECT_VIEW_MAX 100
#define OPTIONS_OBJECT_VIEW_STEP 5
#define OPTIONS_TERRAIN_GRIDS [50, 25, 12.5, 6.25, 3.125]
#define OPTIONS_TERRAIN_DEFAULT 2
#define OPTIONS_RADIO_MODES [[true, 1], [true, 0], [false, 0]]
#define OPTIONS_THIRD_PERSON_LAND [2, 3]
#define OPTIONS_THIRD_PERSON_AIR [1, 3]
#define OPTIONS_FADE_TIME 1
#define OPTIONS_TAB_COLOR_ACTIVE [1, 1, 1, 1]
#define OPTIONS_TAB_COLOR_IDLE [1, 1, 1, 0.6]
#define OPTIONS_IDCS_RANK [OPTIONS_IDC_RANK_LABEL, OPTIONS_IDC_RANK, OPTIONS_IDC_SCORE_LABEL, OPTIONS_IDC_SCORE, OPTIONS_IDC_PLAYTIME_LABEL, OPTIONS_IDC_PLAYTIME]
#define OPTIONS_IDCS_LEADER [OPTIONS_IDC_GROUP_NAME, OPTIONS_IDC_RENAME, OPTIONS_IDC_MEMBERS, OPTIONS_IDC_LEADER]
#define OPTIONS_EDITS [\
    [OPTIONS_IDC_TARGET_FPS, "targetFps", 0, OPTIONS_FPS_MAX]\
]
#define OPTIONS_COMBOS [\
    [OPTIONS_IDC_TERRAIN, "terrain", ["STR_KPPLM_TERRAINLOW", "STR_KPPLM_TERRAINSTANDARD", "STR_KPPLM_TERRAINHIGH", "STR_KPPLM_TERRAINVHIGH", "STR_KPPLM_TERRAINULTRA"]],\
    [OPTIONS_IDC_THIRD_PERSON, "thirdPerson", ["STR_KPPLM_TPDISABLED", "STR_KPPLM_TPVAIR", "STR_KPPLM_TPVLAND", "STR_KPPLM_TPVALL"]],\
    [OPTIONS_IDC_RADIO, "radio", ["STR_KPPLM_RADIONO", "STR_KPPLM_RADIOVOICE", "STR_KPPLM_RADIOALL"]]\
]
#define OPTIONS_SLIDERS [\
    [OPTIONS_IDC_VIEW_FOOT, OPTIONS_IDC_VIEW_FOOT_VALUE, "viewFoot", OPTIONS_VIEW_MIN, OPTIONS_VIEW_MAX, OPTIONS_VIEW_STEP, 1, "%1 m"],\
    [OPTIONS_IDC_VIEW_VEHICLE, OPTIONS_IDC_VIEW_VEHICLE_VALUE, "viewVehicle", OPTIONS_VIEW_MIN, OPTIONS_VIEW_MAX, OPTIONS_VIEW_STEP, 1, "%1 m"],\
    [OPTIONS_IDC_VIEW_AIR, OPTIONS_IDC_VIEW_AIR_VALUE, "viewAir", OPTIONS_VIEW_MIN, OPTIONS_VIEW_MAX, OPTIONS_VIEW_STEP, 1, "%1 m"],\
    [OPTIONS_IDC_OBJECT_VIEW, OPTIONS_IDC_OBJECT_VIEW_VALUE, "objectView", OPTIONS_OBJECT_VIEW_MIN, OPTIONS_OBJECT_VIEW_MAX, OPTIONS_OBJECT_VIEW_STEP, 1, "%1%2"],\
    [OPTIONS_IDC_VOLUME, OPTIONS_IDC_VOLUME_VALUE, "vehicleVolume", 0, 100, 1, 0.01, "%1%2"]\
]
#define OPTIONS_CHECKBOXES [\
    [OPTIONS_IDC_MAP_MARKERS, "mapMarkers"],\
    [OPTIONS_IDC_GROUP_OVERLAY, "groupOverlay"],\
    [OPTIONS_IDC_NAME_TAGS, "nameTags"]\
]

#define VIEW_FACTOR_INTERVAL 0.75
#define VIEW_FACTOR_MIN 0.25
#define VIEW_FACTOR_STEP 0.075
#define VIEW_FACTOR_SAMPLES 3
#define VIEW_FACTOR_MARGIN 0.1

#define INCAPACITATED "INCAPACITATED"
#define UNIT_MARKER_INTERVAL 0.2
#define UNIT_MARKER_REFRESH_TICKS 5
#define UNIT_MARKER_PREFIX "KPLIB_player_unit_"
#define UNIT_MARKER_TYPE_PLAYER "mil_start"
#define UNIT_MARKER_TYPE_WOUNDED "MinefieldAP"
#define UNIT_MARKER_TYPE_AI "mil_triangle"
#define UNIT_MARKER_TYPE_VEHICLE "mil_arrow2"
#define UNIT_MARKER_SIZE [0.75, 0.75]
#define UNIT_MARKER_SIZE_AI [0.6, 0.6]

#define OVERLAY_CACHE_INTERVAL 1
#define OVERLAY_FONT "PuristaMedium"
#define GROUP_OVERLAY_SPREAD 300
#define GROUP_OVERLAY_HEIGHT 2.1
#define GROUP_OVERLAY_LIFT 10
#define GROUP_OVERLAY_FOCUS_X 0.06
#define GROUP_OVERLAY_FOCUS_Y 0.08
#define GROUP_OVERLAY_RANGE_MIN 200
#define GROUP_OVERLAY_TEXT_SIZE 0.03
#define GROUP_OVERLAY_COLOR [0.8, 1, 0.2]
#define GROUP_OVERLAY_COLOR_OWN [1, 0.9, 0.3]
#define GROUP_OVERLAY_ICON_RANK "\A3\Ui_f\data\GUI\Cfg\Ranks\sergeant_gs.paa"
#define GROUP_OVERLAY_ICON_FRAME "\A3\ui_f\data\igui\cfg\cursors\board_ca.paa"
#define NAME_TAG_DISTANCE 32
#define NAME_TAG_LEADER_FACTOR 3
#define NAME_TAG_HEIGHT 2
#define NAME_TAG_HEIGHT_FACTOR 0.75
#define NAME_TAG_ICON_SIZE 0.75
#define NAME_TAG_TEXT_SIZE 0.032
#define NAME_TAG_COLOR_MAIN [0.9, 0.9, 0.9]
#define NAME_TAG_COLOR_OTHER [0.92, 0.7, 0.25]
#define NAME_TAG_TEAM_COLORS [["BLUE", [0.15, 0.35, 1]], ["RED", [0.8, 0, 0]], ["YELLOW", [0.85, 0.85, 0]], ["GREEN", [0, 0.75, 0]]]
#define NAME_TAG_ICON_SOLDIER "\A3\Ui_f\data\GUI\Cfg\Ranks\private_gs.paa"
#define NAME_TAG_ICON_FORMATION_LEADER "\A3\Ui_f\data\GUI\Cfg\Ranks\corporal_gs.paa"
#define NAME_TAG_ICON_LEADER "\A3\Ui_f\data\GUI\Cfg\Ranks\sergeant_gs.paa"
#define NAME_TAG_ICON_COMMANDER "\A3\Ui_f\data\GUI\Cfg\Ranks\general_gs.paa"
#define NAME_TAG_ICON_WOUNDED "\A3\ui_f\data\map\vehicleicons\pictureHeal_ca.paa"

#define COMMS_INTERVAL 10
#define COMMS_RECORD "comms"
#define COMMS_GROUP_VARIABLE "KPLIB_player_channel"
#define COMMS_BASE_FREQUENCY 50
#define COMMS_COMMAND_FREQUENCY 40
#define COMMS_ACRE_CHANNELS 16
#define COMMS_OWN_COLOR "#ffe64d"
#define RADIO_NONE ""
#define RADIO_TFAR "tfar"
#define RADIO_ACRE "acre"
