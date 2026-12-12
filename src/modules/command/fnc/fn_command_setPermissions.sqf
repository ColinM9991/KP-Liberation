/*
    File: fn_command_setPermissions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Replaces the permissions of all known players and tells every machine.

    Parameter(s):
        _permissions - Permissions as [UID, name, flags] [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_permissions", [], [[]]]
];

PSVAR(permissions, _permissions);

[] call KPLIB_fnc_command_addConnectedPlayers;

["KPLIB_command_event_permissionsChanged", [PGVAR(permissions, [])]] call CBA_fnc_globalEvent;
