/*
    File: defines.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        State accessors and constants for the core module.
*/

#define SVAR(var, val) (KPLIB_coreLogic set [#var, val])
#define GVAR(var) (KPLIB_coreLogic get #var)

#define UNIT_COUNT_MAX_ALTITUDE 500

#define SETTINGS_CATEGORY "KP Liberation"

#define FPS_MARKER_INTERVAL 15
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
