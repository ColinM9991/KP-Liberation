/*
    File: defines.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        State accessors and constants for the core module.
*/

#define SVAR(var, val) (KPLIB_coreLogic set [#var, val])
#define GVAR(var) (KPLIB_coreLogic get #var)

#define CORE_CONFIG_SIDES [east, west, resistance, civilian]
#define UNIT_COUNT_MAX_ALTITUDE 500
#define ALTITUDE(object) (((getPosATL object) select 2) min ((getPosASL object) select 2))

#define SETTINGS_CATEGORY "KP Liberation"

#define FPS_MARKER_INTERVAL 15
#define WORK_FRAME_BUDGET 0.002
#define GROUP_CLEANUP_TIMEOUT 60
#define HC_REOFFLOAD_DELAY 10
#define ORPHAN_CHECK_INTERVAL 10
#define ORPHAN_PLAYER_RANGE 1200
#define DEFENDER_COMBAT_DELAY 3
#define ATTACK_MARKER_TYPE "mil_objective"
#define ATTACK_TIMER_INTERVAL 1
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
#define WEATHER_UPDATE_INTERVAL 300
#define WEATHER_TRANSITION_TIME 3600
#define WEATHER_FRONTS [["fixed", [0.25, 0.25], [0, 0], [0.1, 0.2], [24, 24], 1, 0], ["clear", [0, 0.2], [0, 0], [0, 0.25], [6, 18], 3, 0.4], ["fair", [0.2, 0.5], [0, 0], [0.1, 0.4], [6, 18], 3, 0.3], ["overcast", [0.5, 0.7], [0, 0], [0.2, 0.5], [4, 12], 2, 0.25], ["rain", [0.75, 0.9], [0.3, 0.7], [0.35, 0.7], [2, 8], 1.5, 0.5], ["storm", [0.9, 1], [0.7, 1], [0.7, 1], [1, 4], 0.5, 0.1]]
#define WEATHER_SETTING_FRONTS [["fixed"], ["clear", "fair", "overcast"], ["clear", "fair", "overcast", "rain", "storm"]]
#define WEATHER_SUMMER_MONTHS [6, 7, 8]
#define WEATHER_WINTER_MONTHS [11, 12, 1, 2]
#define WEATHER_SUMMER_FACTORS [["clear", 1.5], ["fair", 1.2], ["overcast", 0.8], ["rain", 0.5], ["storm", 0.8]]
#define WEATHER_WINTER_FACTORS [["clear", 0.6], ["fair", 0.8], ["overcast", 1.3], ["rain", 1.5], ["storm", 1.2]]
#define WEATHER_REPEAT_FACTOR 0.5
#define WEATHER_GUST_SHARE 0.6
#define WEATHER_WIND_DIRECTION 240
#define WEATHER_WIND_SPREAD 90
#define WEATHER_FOG_START 4
#define WEATHER_FOG_END 6.5
#define WEATHER_FOG_CLEAR 9
#define WEATHER_FOG_MIN 0.25
#define WEATHER_FOG_SPREAD 0.3
#define WEATHER_FOG_DECAY 0.02
#define WEATHER_FOG_TRANSITION 900
#define WEATHER_FLY_MAX_FOG 0.4
#define WEATHER_FLY_MAX_RAIN 0.6
#define WEATHER_FLY_MAX_WIND 0.7

#define DIAGNOSTICS_INTERVAL_SERVER 120
#define DIAGNOSTICS_INTERVAL_CLIENT 300

#define RESTART_CHECK_INTERVAL 15
#define RESTART_PASSWORD_FILE "\userconfig\restart\myPass.hpp"
#define RESTART_WARNINGS [[60, "lib_restart_60_s", "60 seconds"], [300, "lib_restart_5_min", "5 minutes"], [900, "lib_restart_15_min", "15 minutes"], [1800, "lib_restart_30_min", "30 minutes"]]

#define DIARY_SUBJECT "KPLIB_diary"

#define ACTION_COLOR "#FFFF00"
