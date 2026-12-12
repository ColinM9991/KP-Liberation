/*
    File: defines.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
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

#define UPDATE_INTERVAL 10
#define COUNT_INTERVAL 3
#define STARTBASE_EXCLUSION_RADIUS 250
#define INFANTRY_CAP_BASE 50
#define INFANTRY_CAP_PER_CITY 10
#define CRATE_CAPACITY 100
#define PRODUCTION_TYPE 2
#define PRODUCTION_TYPE_FACTORY 1

#define PRODUCTION_IDD 75801
#define PRODUCTION_IDC_LIST 75802
#define PRODUCTION_IDC_NAME 75803
#define PRODUCTION_IDC_TYPE 75804
#define PRODUCTION_IDC_RESOURCE 75805
#define PRODUCTION_IDC_STORAGE 75806
#define PRODUCTION_IDC_TIMER 75807
#define PRODUCTION_IDC_FACILITIES [75808, 75809, 758010]
#define PRODUCTION_IDC_STOCK [758011, 758012, 758013]
#define PRODUCTION_IDC_MAP 758016
#define PRODUCTION_MAP_ZOOM 0.2
#define PRODUCTION_MAP_TIME 0.5
#define PRODUCTION_COLOR_POSITIVE [0, 0.9, 0, 1]
#define PRODUCTION_COLOR_NEUTRAL [1, 1, 1, 1]
#define PRODUCTION_COLOR_NEGATIVE [0.9, 0, 0, 1]
#define PRODUCTION_COLOR_NO_STORAGE [0.6, 0.6, 0.6, 0.8]
#define PRODUCTION_RESOURCE_COLORS [[0, 0.75, 0, 1], [0.75, 0, 0, 1], [0.75, 0.75, 0, 1], [1, 1, 1, 1]]
#define PRODUCTION_RESOURCE_NAMES ["STR_MANPOWER", "STR_AMMO", "STR_FUEL"]
#define SECTOR_CRATE_ATTEMPTS 10
#define SECTOR_CRATE_STEP_INTERVAL 0.25
#define SECTOR_CRATE_START_DELAY 0.18
#define SVAR(var, val) (KPLIB_resourcesLogic setVariable [#var, val])
#define GVAR(var) (KPLIB_resourcesLogic getVariable #var)

#define CRATE_CLASSES [KPLIB_b_crateSupply, KPLIB_b_crateAmmo, KPLIB_b_crateFuel]
#define CRATE_HEIGHTS [0.6, 0.4, 0.6, 0.3]
#define CRATE_MASS 500
#define CRATE_ACE_CARRY_OFFSET [0, 1.5, 0]
#define CRATE_SPEND_STATS ["stats_supplies_spent", "stats_ammo_spent", "stats_fuel_spent"]

#define STORAGE_UNLOAD_DISTANCE_SMALL 4
#define STORAGE_UNLOAD_DISTANCE_LARGE 6.5
#define STORAGE_UNLOAD_SPACING 1.8
#define STORAGE_UNLOAD_MAX_SLOTS 30
#define STORAGE_FULL_HINT_DURATION 2
#define SAVE_RANGE_FACTOR 1.2

#define START_CRATE_COUNT 6
#define START_CRATE_VALUE 100
#define START_CRATE_HEIGHT 150
#define START_CRATE_SPREAD 80
#define START_CRATE_DELAY 10
#define START_CRATE_TUTORIAL_DELAY 3
#define START_CRATE_SMOKE_DELAY 25
#define START_CRATE_SMOKE "SmokeShellGreen"
#define TUTORIAL_FOB_TASK "KPLIB_Tasks_Tutorial_Fob"
#define TUTORIAL_FOB_BUILT_TASK "KPLIB_Tasks_Tutorial_Fob_02"
