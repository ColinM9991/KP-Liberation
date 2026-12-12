/*
    File: defines.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Macros and constants of the campaign module.
*/

#define SVAR(var, val) (KPLIB_campaignLogic setVariable [#var, val])
#define GVAR(var) (KPLIB_campaignLogic getVariable #var)
#define PSVAR(var, val) (KPLIB_campaignLogic setVariable [#var, val, true])
#define PGVAR(var, default) (KPLIB_campaignLogic getVariable [#var, default])
#define IS_PLAYER_SECTOR(marker) (marker in (KPLIB_campaignLogic getVariable ["playerSectorSet", createHashMap]))

#define SECTOR_MARKER(sector) (sector getVariable "KPLIB_campaign_marker")
#define SECTOR_OWNER(sector) (sector getVariable ["KPLIB_campaign_owner", sideUnknown])
#define SECTOR_BLUFOR_NEAR(sector) (sector getVariable ["KPLIB_campaign_bluforNear", 0])
#define SECTOR_ELAPSED(sector) (time - (sector getVariable ["KPLIB_campaign_stateTime", time]))
#define SECTOR_DEFENDERS(sector) (sector getVariable ["KPLIB_campaign_defenders", grpNull])
#define SECTOR_POSITION(sector) (sector getVariable "KPLIB_campaign_position")

#define SECTOR_SCAN_INTERVAL 1

#define ACTIVATION_THRESHOLDS [10, 6, 4, 3, 2, 1]
#define ACTIVATION_STEP_DELAY 5
#define ACTIVATION_COOLDOWN 40
#define GARRISON_TIMEOUT 180

#define CAPITAL_CAPTURE_RADIUS_FACTOR 1.4
#define CAPTURE_DEACTIVATION_DELAY 60

#define DESPAWN_DELAY 60
#define DESPAWN_RANGE_MARGIN 300
#define DESPAWN_EXTRA_AFTER_MINUTES 5

#define ATTACK_CONFIRM_DELAY 5
#define ATTACK_DEFEND_DELAY 60
#define DEFENDER_CLEANUP_DELAY 60

#define VICTORY_CAPITALS_AND_MILITARY 1
#define VICTORY_CAPITALS_AND_60_PERCENT 2
#define VICTORY_CAPITALS_AND_80_PERCENT 3
#define VICTORY_ALL_SECTORS 4
#define VICTORY_CHECK_DELAY 5
#define VICTORY_CLEANUP_DELAY 20

#define SAVE_DELAY 1
#define MARKER_UPDATE_INTERVAL 1
#define ATTACK_MARKER_PREFIX "KPLIB_campaign_attack"
#define UNLOCK_MARKER_OFFSET 125
#define CAPTURE_MAX_ENEMIES 3
#define CAPTURE_RATIO 0.85
#define CAPTURE_RATIO_MIN 0.51
#define ACTIVATION_RANGE_MIN_FACTOR 0.75

#define STAT_PLAYTIME "stats_playtime"
#define STAT_RABBITS "stats_rabbits_killed"
#define STAT_NAMES [\
    "stats_ammo_produced", "stats_ammo_spent", "stats_blufor_soldiers_killed", "stats_blufor_soldiers_recruited", "stats_blufor_teamkills",\
    "stats_blufor_vehicles_built", "stats_blufor_vehicles_killed", "stats_civilian_buildings_destroyed", "stats_civilian_vehicles_killed",\
    "stats_civilian_vehicles_killed_by_players", "stats_civilian_vehicles_seized", "stats_civilians_healed", "stats_civilians_killed",\
    "stats_civilians_killed_by_players", "stats_fobs_built", "stats_fobs_lost", "stats_fuel_produced", "stats_fuel_spent", "stats_hostile_battlegroups",\
    "stats_ieds_detonated", "stats_opfor_killed_by_players", "stats_opfor_soldiers_killed", "stats_opfor_vehicles_killed",\
    "stats_opfor_vehicles_killed_by_players", "stats_player_deaths", "stats_playtime", "stats_prisoners_captured", "stats_readiness_earned",\
    "stats_reinforcements_called", "stats_resistance_killed", "stats_resistance_teamkills", "stats_resistance_teamkills_by_players",\
    "stats_secondary_objectives", "stats_sectors_liberated", "stats_sectors_lost", "stats_potato_respawns", "stats_supplies_produced",\
    "stats_supplies_spent", "stats_vehicles_recycled"\
]

#define JOURNAL_LIMIT 60
#define JOURNAL_BRIEF_LIMIT 25
#define JOURNAL_RECORD "journal"
#define JOURNAL_PROFILE_KEY "KPLIB_campaign_session"
#define JOURNAL_HEADING_SIZE 16

#define OBJECTIVE_LAPTOP_CLASSES ["Land_Laptop_unfolded_F", "Land_Laptop_02_unfolded_F"]
#define OBJECTIVE_DEFAULT_WEIGHT 1
#define OBJECTIVE_TASK_PREFIX "KPLIB_objective_"
#define OBJECTIVE_TASK_CLEANUP 300
#define OBJECTIVE_COUNTS [["capital", 3], ["military", 2]]
#define OBJECTIVE_RADIUS_FACTOR 0.6
#define OBJECTIVE_SEARCH_RADIUS 30
#define OBJECTIVE_MARKER_PREFIX "KPLIB_campaign_objective_"
#define OBJECTIVE_MARKER_RADIUS 40
#define OBJECTIVE_MARKER_OFFSET 30
#define OBJECTIVE_MARKER_ALPHA 0.6
#define OBJECTIVE_ACTION_RANGE 5
#define OBJECTIVE_CHECK_INTERVAL 1
#define OBJECTIVE_SERVER_RANGE 10
#define OBJECTIVE_HOLD_TIME 8
#define OBJECTIVE_ACTION_PRIORITY 1000
#define OBJECTIVE_ICON "\a3\ui_f\data\igui\cfg\holdactions\holdaction_hack_ca.paa"

#define PLAYER_GARRISON_GROUP_SIZE 8
#define PLAYER_GARRISON_SPREAD 60
#define PLAYER_GARRISON_VEHICLE_SEARCH [10, 120, "B_MRAP_01_F"]
#define PLAYER_GARRISON_STORE_RANGE_FACTOR 1.5
