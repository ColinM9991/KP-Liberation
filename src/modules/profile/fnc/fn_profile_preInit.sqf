/*
    File: fn_profile_preInit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the profile state on the server.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


if (!isServer) exitWith {};

KPLIB_profileLogic = createHashMap;

SVAR(types, createHashMap);
SVAR(profiles, []);
SVAR(removed, []);
SVAR(machine, locationNull);

["KPLIB_persistence_event_load", KPLIB_fnc_profile_load] call CBA_fnc_addEventHandler;
["KPLIB_persistence_event_save", KPLIB_fnc_profile_save] call CBA_fnc_addEventHandler;
["KPLIB_persistence_event_loaded", {[] call KPLIB_fnc_profile_start;}] call CBA_fnc_addEventHandler;

["Module initialized", "PROFILE"] call KPLIB_fnc_core_log;
