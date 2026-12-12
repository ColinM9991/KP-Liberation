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

private _entry = (_display getVariable "KPLIB_command_permissions") getOrDefault [_uid, []];
private _flags = [_entry, PERMISSION_FLAGS, PERMISSION_NONE] call KPLIB_fnc_core_selectOrDefault;

{
    _x params ["_background", "_picture"];

    private _isGranted = _flags select _forEachIndex;

    _picture ctrlSetText (["", UI_ICON_CHECK] select _isGranted);
    _background ctrlSetBackgroundColor ([UI_RGBA_BUTTON, UI_RGBA_ACTIVE] select _isGranted);
} forEach ((_display getVariable "KPLIB_command_rows") getOrDefault [_uid, []]);
