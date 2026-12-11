/*
    File: fn_command_refreshPermissionRow.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Colours the permission toggles of one player in the open permissions dialog by granted or denied.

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

private _entry = (_display getVariable "KPLIB_command_permissions") getOrDefault [_uid, []];
private _flags = [_entry, PERMISSION_FLAGS, PERMISSION_NONE] call KPLIB_fnc_core_selectOrDefault;

{
    private _color = [PERMISSIONS_COLOR_DENIED, PERMISSIONS_COLOR_GRANTED] select (_flags select _forEachIndex);

    _x ctrlSetTextColor _color;
    _x ctrlSetActiveColor _color;
} forEach ((_display getVariable "KPLIB_command_rows") getOrDefault [_uid, []]);
