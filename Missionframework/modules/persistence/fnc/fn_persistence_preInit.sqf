/*
    File: fn_persistence_preInit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Declares persistence module state. Runs on every machine before mission objects are initialized.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

KPLIB_persistenceLogic = createHashMap;

if (isServer) then {
    ["KPLIB_core_event_started", {[] call KPLIB_fnc_persistence_init;}] call CBA_fnc_addEventHandler;
};

["Module initialized", "PERSISTENCE"] call KPLIB_fnc_core_log;
