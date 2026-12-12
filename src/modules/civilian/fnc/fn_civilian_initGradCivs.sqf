/*
    File: fn_civilian_initGradCivs.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2022-07-25
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT
    
    Description:
        Adds the GRAD Civs translation code to use the existing kill handler (KPLIB_manageKills).
        Also adds exclusion zones based on existing FOBs and military zones, factories and towers.
    
    Parameter(s):
        NONE
    
    Returns:
        NONE
*/

#include "..\defines.hpp"

[format ["Initializing Civilians %1 %2", KPLIB_c_units, KPLIB_c_vehicles], "GRAD CIVS"] call KPLIB_fnc_core_log;

["grad_civs_lifecycle_civClasses", str KPLIB_c_units, 1, "server", true] call CBA_settings_fnc_set;
["grad_civs_cars_vehicles", str KPLIB_c_vehicles, 1, "server", true] call CBA_settings_fnc_set;

{
    [getMarkerPos _x, GRAD_CIVS_SECTOR_EXCLUSION] call KPLIB_fnc_civilian_addGradCivsExclusion;
} forEach (["startbase_marker"] + KPLIB_sectors_military + KPLIB_sectors_tower + KPLIB_sectors_factory);

publicVariable "grad_civs_common_exclusion_zones";

[format ["Initialized GRAD CIVS with exclusion zones: %1", grad_civs_common_exclusion_zones], "GRAD CIVS"] call KPLIB_fnc_core_log;
