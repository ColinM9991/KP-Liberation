/*
    File: defines.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        State accessors and constants for the core module.
*/

#define SVAR(var, val) (KPLIB_coreLogic set [#var, val])
#define GVAR(var) (KPLIB_coreLogic get #var)

#define UNIT_COUNT_MAX_ALTITUDE 500
#define ALTITUDE(object) (((getPosATL object) select 2) min ((getPosASL object) select 2))

#define SETTINGS_CATEGORY "KP Liberation"

#define FPS_MARKER_INTERVAL 15
#define WORK_FRAME_BUDGET 0.002
#define GROUP_CLEANUP_INTERVAL 600
#define DEFENDER_COMBAT_DELAY 3
#define ATTACK_MARKER_TYPE "mil_objective"
#define HINT_DURATION 3
#define CAPTIVE_SURRENDER_ANIMATION "AmovPercMstpSnonWnonDnon_AmovPercMstpSsurWnonDnon"
#define CAPTIVE_STAND_ANIMATION "AmovPercMstpSsurWnonDnon_AmovPercMstpSnonWnonDnon"
#define CAPTIVE_SIT_ANIMATION "AmovPercMstpSnonWnonDnon_AmovPsitMstpSnonWnonDnon_ground"
#define CAPTIVE_SITTING_ANIMATION "AidlPsitMstpSnonWnonDnon_ground00"
#define CAPTIVE_ANIMATION_DELAY 2
#define CAPTIVE_SEAT_DELAY 5
#define CAPTIVE_LOCALITY_TIMEOUT 60
#define HEADLESS_VIEW_DISTANCE 1600
#define RESPAWN_CLEAR_RADIUS 200
#define SELECTION_MARKER "spawn_marker"
#define CREW_SIZE 3
#define CLEARANCE_TYPES ["TREE", "SMALL TREE", "BUSH", "ROCK", "ROCKS"]

#define TIME_INTERVAL 10
#define NIGHT_START 20
#define NIGHT_END 4
#define NIGHT_TIME_FACTOR 4
#define FOG_INTERVAL 30
#define FOG_CHANGE_TIME 5
#define WEATHER_INTERVAL 3000
#define WEATHER_TRANSITION_TIME 3600
#define WEATHER_FIXED [0.25]
#define WEATHER_MILD [0, 0.05, 0.1, 0.15, 0.2, 0.25, 0.3, 0.35, 0.4, 0.45, 0.5, 0.55]
#define WEATHER_FULL [0, 0.1, 0.15, 0.2, 0.25, 0.3, 0.325, 0.35, 0.375, 0.4, 0.425, 0.45, 0.475, 0.5, 0.525, 0.55, 0.575, 0.6, 0.65, 0.7, 0.75, 0.8, 0.85, 0.9, 0.95, 1]

#define DIAGNOSTICS_INTERVAL_SERVER 120
#define DIAGNOSTICS_INTERVAL_CLIENT 300

#define RESTART_CHECK_INTERVAL 15
#define RESTART_PASSWORD_FILE "\userconfig\restart\myPass.hpp"
#define RESTART_WARNINGS [[60, "lib_restart_60_s", "60 seconds"], [300, "lib_restart_5_min", "5 minutes"], [900, "lib_restart_15_min", "15 minutes"], [1800, "lib_restart_30_min", "30 minutes"]]

#define DIARY_SUBJECT "KPLIB_diary"

#define ACTION_COLOR "#FFFF00"
