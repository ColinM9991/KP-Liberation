/*
    File: fn_command_togglePermission.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Changes the permissions of one player in the open permissions dialog.

    Parameter(s):
        _uid - UID of the entry [STRING, defaults to ""]
        _name - Player name of the entry [STRING, defaults to ""]
        _change - Permission key to flip, or a value to give every permission [STRING or BOOL, defaults to ""]
        _display - Permissions display [DISPLAY, defaults to displayNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_uid", "", [""]],
    ["_name", "", [""]],
    ["_change", "", ["", true]],
    ["_display", displayNull, [displayNull]]
];

private _permissions = _display getVariable "KPLIB_command_permissions";
private _defaults = [values _permissions] call KPLIB_fnc_command_getDefaultFlags;
private _entry = _permissions getOrDefault [_uid, [_uid, _name, []], true];
private _flags = [_entry select PERMISSION_FLAGS, _defaults] call KPLIB_fnc_command_resolveFlags;

if (_change isEqualType "") then {
    _flags set [_change, !(_flags getOrDefault [_change, false])];
} else {
    {
        _flags set [_x, _change];
    } forEach KPLIB_command_permissionOrder;
};

_entry set [PERMISSION_FLAGS, _flags toArray false];

[_display, _uid] call KPLIB_fnc_command_refreshPermissionRow;
