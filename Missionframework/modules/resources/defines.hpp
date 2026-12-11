/*
    File: defines.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        State accessors and constants for the resources module.
*/

#define PSVAR(var, val) (KPLIB_resourcesLogic setVariable [#var, val, true])
#define PGVAR(var, default) (KPLIB_resourcesLogic getVariable [#var, default])
#define PUBLISH(var, val) if (PGVAR(var, []) isNotEqualTo (val)) then {PSVAR(var, val);}

#define PRODUCTION_NAME 0
#define PRODUCTION_SECTOR 1
#define PRODUCTION_STORAGE 3
#define PRODUCTION_FACILITIES 4
#define PRODUCTION_RESOURCE 7
#define PRODUCTION_TIMER 8
#define PRODUCTION_SUPPLIES 9
#define PRODUCTION_AMMO 10
#define PRODUCTION_FUEL 11

#define PRODUCTION_RESOURCE_NONE 3
#define PRODUCTION_CRATE_VALUE 100
#define PRODUCTION_STORAGE_CAPACITY 12
#define PRODUCTION_STORAGE_SEARCH_RADIUS 100
#define PRODUCTION_TICK_INTERVAL 60

#define FACILITY_COST 100
#define FACILITY_COST_OWN_RESOURCE 50

#define STORAGE_TYPE_FOB 0
#define STORAGE_TYPE_SECTOR 1

#define UPDATE_INTERVAL 3
#define COUNT_INTERVAL 1
#define STARTBASE_EXCLUSION_RADIUS 250
#define INFANTRY_CAP_BASE 50
#define INFANTRY_CAP_PER_CITY 10
#define CRATE_CAPACITY 100
