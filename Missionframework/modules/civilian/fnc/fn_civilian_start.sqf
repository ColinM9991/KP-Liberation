/*
    File: fn_civilian_start.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_persistence_event_loaded handler. Starts the recurring work of the civilian module.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

{
    GVAR(sectorBuildings) set [_x, [_x] call KPLIB_fnc_civilian_countBuildings];
} forEach (KPLIB_sectors_city + KPLIB_sectors_capital);

[KPLIB_fnc_civilian_updateAmbushSectors, AMBUSH_SECTOR_INTERVAL] call CBA_fnc_addPerFrameHandler;

[] call KPLIB_fnc_civilian_startInformant;

[KPLIB_fnc_civilian_updateCivilAffairs, CIVIL_AFFAIRS_INTERVAL] call CBA_fnc_addPerFrameHandler;

if (!KPLIB_use_liberation_civilians) exitWith {
    [] call KPLIB_fnc_civilian_initGradCivs;
};

if (KPLIB_param_civActivity > 0) then {
    [] call KPLIB_fnc_civilian_startPatrols;
};
