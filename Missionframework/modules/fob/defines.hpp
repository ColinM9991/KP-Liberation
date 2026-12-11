/*
    File: defines.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Macros and constants of the FOB module.
*/

#define SVAR(var, val) (KPLIB_fobLogic setVariable [#var, val])
#define GVAR(var) (KPLIB_fobLogic getVariable #var)
#define PSVAR(var, val) (KPLIB_fobLogic setVariable [#var, val, true])
#define PGVAR(var, default) (KPLIB_fobLogic getVariable [#var, default])

#define SITE_POSITION(site) (site getVariable "KPLIB_fob_position")
#define SITE_OWNER(site) (site getVariable ["KPLIB_fob_owner", sideUnknown])
#define SITE_ELAPSED(site) (time - (site getVariable ["KPLIB_fob_stateTime", time]))
#define SITE_DEFENDERS(site) (site getVariable ["KPLIB_fob_defenders", grpNull])

#define SITE_SCAN_INTERVAL 1

#define ATTACK_CONFIRM_DELAY 5
#define ATTACK_DEFEND_DELAY 60
#define DEFENDER_CLEANUP_DELAY 60

#define NAME_RADIUS 100
#define BUILDING_OFFSET [15, 2, 0]
#define BUILDING_CLEARANCE_RADIUS 20
#define DESTRUCTION_RANGE_FACTOR 1.2
#define DESTRUCTION_DELAY 4

#define SAVE_DELAY 1
#define MARKER_UPDATE_INTERVAL 1
#define ATTACK_MARKER_PREFIX "KPLIB_fob_attack"
#define REPACKAGE_RADIUS 250
#define REPACKAGE_SPAWN_DELAY 0.5
#define REPACKAGE_SPAWN_SEARCH [10, 250, "B_Heli_Transport_01_F"]
