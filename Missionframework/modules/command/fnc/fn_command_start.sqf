/*
    File: fn_command_start.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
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

addMissionEventHandler ["HandleDisconnect", {
    params ["", "", "_uid"];

    deleteVehicle (GVAR(zeusByUid) getOrDefault [_uid, objNull]);
    GVAR(zeusByUid) deleteAt _uid;

    false
}];

[] call KPLIB_fnc_command_addConnectedPlayers;
[] call KPLIB_fnc_command_createSupportModules;

[KPLIB_fnc_command_syncZeusObjects, ZEUS_SYNC_INTERVAL] call CBA_fnc_addPerFrameHandler;

if (KPLIB_param_highCommand) then {
    [] call KPLIB_fnc_command_startHighCommand;
};
