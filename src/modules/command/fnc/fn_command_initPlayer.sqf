/*
    File: fn_command_initPlayer.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sets up the command features of the local player.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

[] call KPLIB_fnc_command_updateOwnPermissions;

["KPLIB_command_event_playerJoined", [getPlayerUID player, name player]] call CBA_fnc_serverEvent;

if (KPLIB_param_permissions && {PGVAR(permissions, []) isEqualTo []}) then {
    hint localize "STR_PERMISSION_WARNING";

    ["KPLIB_command_event_permissionsChanged", {
        params [["_permissions", [], [[]]]];

        if (_permissions isEqualTo []) exitWith {};

        hintSilent "";
        [_thisType, _thisId] call CBA_fnc_removeEventHandler;
    }, []] call CBA_fnc_addEventHandlerArgs;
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
