/*
    File: fn_command_hasPermission.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks if the local player holds a permission.

    Parameter(s):
        _permission - Permission key, such as "light", "armored", "air", "construction", "recycling" or "misc" [STRING, defaults to ""]

    Returns:
        True if the player holds the permission [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_permission", "", [""]]
];

if !(KPLIB_param_permissions) exitWith {true};

private _own = GVAR(ownPermissions);

if (isNil "_own") exitWith {false};

_own getOrDefault [_permission, false]
