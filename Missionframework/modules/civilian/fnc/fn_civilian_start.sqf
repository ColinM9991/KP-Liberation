/*
    File: fn_civilian_start.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_persistence_event_loaded handler. Counts the intact buildings of every town for the
        liberation penalty and starts the recurring work of the module: ambushes, the informant and
        the civilian traffic, or GRAD Civs when that mod is loaded.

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

if (!KPLIB_use_liberation_civilians) exitWith {
    [] call KPLIB_fnc_civilian_initGradCivs;
};

if (KPLIB_param_civActivity > 0) then {
    [] call KPLIB_fnc_civilian_startPatrols;
};
