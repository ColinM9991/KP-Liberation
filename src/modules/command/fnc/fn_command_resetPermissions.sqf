/*
    File: fn_command_resetPermissions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gives every player in the permissions dialog the default permissions. The change applies once saved.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _display = findDisplay PERMISSIONS_IDD;
private _permissions = _display getVariable ["KPLIB_command_permissions", createHashMap];
private _defaults = [values _permissions] call KPLIB_fnc_command_getDefaultFlags;

{
    if (_x isNotEqualTo PERMISSION_DEFAULT_UID) then {
        _y set [PERMISSION_FLAGS, +_defaults];
    };
} forEach _permissions;

[_display] call KPLIB_fnc_command_fillPermissions;
