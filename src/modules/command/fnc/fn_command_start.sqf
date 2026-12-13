/*
    File: fn_command_start.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-13
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts the server side of the command module once the save is loaded.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (!isNull (missionNamespace getVariable ["zm1", objNull])) then {
    deleteVehicle zm1;
};

["HandleDisconnect", {
    params ["", "", "_uid"];

    deleteVehicle (GVAR(zeusByUid) getOrDefault [_uid, objNull]);
    GVAR(zeusByUid) deleteAt _uid;
}] call KPLIB_fnc_core_addMissionEventHandler;

[] call KPLIB_fnc_command_addConnectedPlayers;
[] call KPLIB_fnc_command_createSupportModules;

["EntityCreated", {
    params ["_entity"];

    [{[[_this]] call KPLIB_fnc_command_addZeusObjects;}, _entity] call CBA_fnc_execNextFrame;
}] call KPLIB_fnc_core_addMissionEventHandler;
["EntityRespawned", {
    params ["_entity"];

    [[_entity]] call KPLIB_fnc_command_addZeusObjects;
}] call KPLIB_fnc_core_addMissionEventHandler;
["EntityKilled", {
    params ["_entity"];

    {
        _x removeCuratorEditableObjects [[_entity], true];
    } forEach allCurators;
}] call KPLIB_fnc_core_addMissionEventHandler;

{
    [_x, {
        params [["_vehicle", objNull, [objNull]]];

        [[_vehicle]] call KPLIB_fnc_command_addZeusObjects;
    }] call CBA_fnc_addEventHandler;
} forEach ["KPLIB_logistics_event_vehicleCaptured", "KPLIB_logistics_event_vehicleSeized"];

[KPLIB_fnc_command_syncZeusObjects, ZEUS_SYNC_INTERVAL] call CBA_fnc_addPerFrameHandler;

if (KPLIB_param_highCommand) then {
    [] call KPLIB_fnc_command_startHighCommand;
};
