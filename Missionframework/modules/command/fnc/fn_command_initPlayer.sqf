/*
    File: fn_command_initPlayer.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sets up the command features of the local player: permission cache and warning, commander whitelist,
        vehicle permission checks and the handling of objects placed through Zeus.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

[] call KPLIB_fnc_command_updateOwnPermissions;

["KPLIB_command_event_playerJoined", [getPlayerUID player, name player]] call CBA_fnc_serverEvent;

if (KPLIB_param_permissions) then {
    [{
        params ["", "_handle"];

        if (PGVAR(permissions, []) isNotEqualTo []) exitWith {
            hintSilent "";
            [_handle] call CBA_fnc_removePerFrameHandler;
        };

        hint localize "STR_PERMISSION_WARNING";
    }, PERMISSION_WARNING_INTERVAL] call CBA_fnc_addPerFrameHandler;
};

if (KPLIB_param_cmdrWhitelist) then {
    [KPLIB_fnc_command_enforceWhitelist, [], WHITELIST_CHECK_DELAY] call CBA_fnc_waitAndExecute;
};

player addEventHandler ["GetInMan", {
    params ["", "", "_vehicle"];

    [_vehicle] call KPLIB_fnc_command_checkVehiclePermission;
}];
player addEventHandler ["SeatSwitchedMan", {
    params ["", "", "_vehicle"];

    [_vehicle] call KPLIB_fnc_command_checkVehiclePermission;
}];

{
    _x addEventHandler ["CuratorObjectPlaced", {
        params ["", "_object"];

        [_object] call KPLIB_fnc_command_handlePlacedZeusObject;
    }];
} forEach allCurators;

if (player isEqualTo ([] call KPLIB_fnc_command_getCommander) && {KPLIB_param_zeusCommander}) then {
    [KPLIB_fnc_command_requestZeus, [], ZEUS_REQUEST_DELAY] call CBA_fnc_waitAndExecute;
};
