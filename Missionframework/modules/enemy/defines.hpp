/*
    File: defines.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Macros and constants of the enemy module.
*/

#define SVAR(var, val) (KPLIB_enemyLogic set [#var, val])
#define GVAR(var) (KPLIB_enemyLogic get #var)

#define GARRISON_MIN_BUILDING_POSITIONS 5
#define GARRISON_VEHICLE_SPAWN_DELAY 0.25
#define GARRISON_SETTLE_DELAY 10
#define GARRISON_CAPTURED_CLEANUP_DELAY 600

#define CAPITAL_CAPTURE_RADIUS_FACTOR 1.4
#define CAPTURE_SURRENDER_RADIUS_FACTOR 1.2
#define DEFENCE_SURRENDER_RADIUS_FACTOR 0.8

#define COUNTER_ATTACK_DELAY 46
#define COUNTER_ATTACK_INFANTRY_CHANCE 45
#define READINESS_SOFT_CAP 100
#define READINESS_SOFT_CAP_MAX_DIFFICULTY 2
