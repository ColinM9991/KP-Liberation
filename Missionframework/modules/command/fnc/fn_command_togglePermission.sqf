/*
    File: fn_command_togglePermission.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Changes the permissions of one player in the open permissions dialog.
        A permission number toggles that permission, a list of flags replaces all permissions of the player.

    Parameter(s):
        _uid - UID of the player, or "Default" [STRING, defaults to ""]
        _name - Name of the player [STRING, defaults to ""]
        _change - Permission number to toggle or flags to set [NUMBER or ARRAY, defaults to []]
        _display - Permissions dialog [DISPLAY, defaults to displayNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_uid", "", [""]],
    ["_name", "", [""]],
    ["_change", [], [0, []]],
    ["_display", displayNull, [displayNull]]
];

private _permissions = _display getVariable "KPLIB_command_permissions";
private _entry = _permissions getOrDefault [_uid, [_uid, _name, PERMISSION_NONE], true];

if (_change isEqualType 0) then {
    private _flags = _entry select PERMISSION_FLAGS;
    _flags set [_change, !(_flags select _change)];
} else {
    _entry set [PERMISSION_FLAGS, +_change];
};

[_display, _uid] call KPLIB_fnc_command_refreshPermissionRow;
