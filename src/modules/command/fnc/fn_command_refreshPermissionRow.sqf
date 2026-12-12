/*
    File: fn_command_refreshPermissionRow.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shows the granted permissions of one player in the open permissions dialog.

    Parameter(s):
        _display - Permissions dialog [DISPLAY, defaults to displayNull]
        _uid - UID of the player, or "Default" [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_display", displayNull, [displayNull]],
    ["_uid", "", [""]]
];

private _permissions = _display getVariable "KPLIB_command_permissions";
private _entry = _permissions getOrDefault [_uid, []];
private _defaults = [values _permissions] call KPLIB_fnc_command_getDefaultFlags;
private _flags = [[_entry, PERMISSION_FLAGS, []] call KPLIB_fnc_core_selectOrDefault, _defaults] call KPLIB_fnc_command_resolveFlags;

{
    _y cbSetChecked (_flags getOrDefault [_x, false]);
} forEach ((_display getVariable "KPLIB_command_rows") getOrDefault [_uid, createHashMap]);
