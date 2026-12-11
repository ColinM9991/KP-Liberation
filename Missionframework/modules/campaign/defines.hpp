/*
    File: defines.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Macros and constants of the campaign module.
*/

#define SVAR(var, val) (KPLIB_campaignLogic setVariable [#var, val])
#define GVAR(var) (KPLIB_campaignLogic getVariable #var)
#define PSVAR(var, val) (KPLIB_campaignLogic setVariable [#var, val, true])
#define PGVAR(var, default) (KPLIB_campaignLogic getVariable [#var, default])

#define SECTOR_MARKER(sector) (sector getVariable "KPLIB_campaign_marker")
#define SECTOR_OWNER(sector) (sector getVariable ["KPLIB_campaign_owner", sideUnknown])
#define SECTOR_BLUFOR_NEAR(sector) (sector getVariable ["KPLIB_campaign_bluforNear", 0])
#define SECTOR_ELAPSED(sector) (time - (sector getVariable ["KPLIB_campaign_stateTime", time]))
#define SECTOR_DEFENDERS(sector) (sector getVariable ["KPLIB_campaign_defenders", grpNull])
#define SECTOR_SCAN_DUE(sector) (time >= (sector getVariable ["KPLIB_campaign_nextScan", 0]))
#define SECTOR_SCHEDULE_SCAN(sector) (sector setVariable ["KPLIB_campaign_nextScan", time + SECTOR_SCAN_INTERVAL])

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
