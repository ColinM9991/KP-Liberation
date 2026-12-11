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
