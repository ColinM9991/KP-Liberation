/*
    File: fn_command_preInit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the replicated command state on the server and registers the module's event handlers.
        Runs on every machine before mission objects are initialized.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

KPLIB_command_permissionTypes = createHashMap;
KPLIB_command_permissionOrder = [];

{
    _x params ["_key", "_name"];

    [_key, format ["STR_PERMISSIONS_HEADER_%1", _name], format ["STR_PERMISSIONS_TOOLTIP_%1", _name]] call KPLIB_fnc_command_registerPermission;
} forEach [
    ["light", "LIGHT"],
    ["armored", "ARMORED"],
    ["air", "AIR"],
    ["construction", "CONSTRUCTION"],
    ["recycling", "RECYCLING"],
    ["misc", "MISC"],
    ["garrison", "GARRISON"]
];

if (isServer) then {
    KPLIB_commandLogic = [true] call CBA_fnc_createNamespace;
    publicVariable "KPLIB_commandLogic";

    PSVAR(permissions, []);
    SVAR(zeusByUid, createHashMap);

    ["KPLIB_persistence_event_load", KPLIB_fnc_command_load] call CBA_fnc_addEventHandler;
    ["KPLIB_persistence_event_save", KPLIB_fnc_command_save] call CBA_fnc_addEventHandler;
    ["KPLIB_persistence_event_loaded", KPLIB_fnc_command_start] call CBA_fnc_addEventHandler;

    ["KPLIB_command_event_playerJoined", KPLIB_fnc_command_addPlayer] call CBA_fnc_addEventHandler;
    ["KPLIB_command_event_permissionsChangeRequested", KPLIB_fnc_command_setPermissions] call CBA_fnc_addEventHandler;
    ["KPLIB_command_event_zeusRequested", KPLIB_fnc_command_createZeus] call CBA_fnc_addEventHandler;
    ["KPLIB_command_event_zeusAddonsRequested", {
        params [["_zeus", objNull, [objNull]], ["_addons", [], [[]]]];

        _zeus addCuratorAddons _addons;
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_fob_event_built", KPLIB_fnc_command_updateZeusAreas] call CBA_fnc_addEventHandler;
    ["KPLIB_fob_event_removed", KPLIB_fnc_command_updateZeusAreas] call CBA_fnc_addEventHandler;
    ["KPLIB_command_event_garrisonAssignRequested", KPLIB_fnc_command_assignGarrison] call CBA_fnc_addEventHandler;
    ["KPLIB_command_event_garrisonReleaseRequested", KPLIB_fnc_command_releaseGarrison] call CBA_fnc_addEventHandler;
};

if (hasInterface) then {
    ["KPLIB_core_event_playerReady", KPLIB_fnc_command_initPlayer] call CBA_fnc_addEventHandler;
    ["KPLIB_core_event_playerSpawned", KPLIB_fnc_command_linkSupportModule] call CBA_fnc_addEventHandler;
    ["KPLIB_command_event_permissionsChanged", KPLIB_fnc_command_updateOwnPermissions] call CBA_fnc_addEventHandler;
    ["KPLIB_command_event_zeusAssigned", KPLIB_fnc_command_initAssignedZeus] call CBA_fnc_addEventHandler;
    ["KPLIB_core_event_playerSpawned", KPLIB_fnc_command_addGarrisonAction] call CBA_fnc_addEventHandler;
    ["KPLIB_core_event_playerReady", {
        [KPLIB_fnc_command_updateGarrisonSector, GARRISON_SECTOR_INTERVAL] call CBA_fnc_addPerFrameHandler;
    }] call CBA_fnc_addEventHandler;
    ["KPLIB_command_event_garrisonChanged", {
        params [["_message", "", [""]]];

        [localize _message] call CBA_fnc_notify;
        [] call KPLIB_fnc_command_refreshGarrison;
    }] call CBA_fnc_addEventHandler;
};

["Module initialized", "COMMAND"] call KPLIB_fnc_core_log;
