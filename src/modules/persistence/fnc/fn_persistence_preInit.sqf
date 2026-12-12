/*
    File: fn_persistence_preInit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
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

SVAR(isSavePending, false);
SVAR(isLocked, false);

if (isServer) then {
    ["KPLIB_core_event_started", {[] call KPLIB_fnc_persistence_init;}] call CBA_fnc_addEventHandler;

    {
        [_x, {[] call KPLIB_fnc_persistence_requestSave;}] call CBA_fnc_addEventHandler;
    } forEach SAVE_EVENTS;

    ["KPLIB_persistence_event_exportRequested", KPLIB_fnc_persistence_export] call CBA_fnc_addEventHandler;
    ["KPLIB_persistence_event_importRequested", KPLIB_fnc_persistence_import] call CBA_fnc_addEventHandler;
};

if (hasInterface) then {
    ["KPLIB_core_event_playerSpawned", KPLIB_fnc_persistence_addAdminAction] call CBA_fnc_addEventHandler;
    ["KPLIB_persistence_event_exported", KPLIB_fnc_persistence_storeExport] call CBA_fnc_addEventHandler;
    ["KPLIB_persistence_event_importRejected", {
        [localize "STR_PERSISTENCE_ADMIN_REJECTED"] call CBA_fnc_notify;
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_persistence_event_imported", {
        params [["_admin", "", [""]]];

        [format [localize "STR_PERSISTENCE_ADMIN_IMPORTED", _admin]] call CBA_fnc_notify;
    }] call CBA_fnc_addEventHandler;
};

["Module initialized", "PERSISTENCE"] call KPLIB_fnc_core_log;
