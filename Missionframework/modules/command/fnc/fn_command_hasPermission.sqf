/*
    File: fn_command_hasPermission.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks if the local player holds a permission. Everything is allowed when the permission system is disabled.
        Permissions: 0 light vehicles, 1 armoured vehicles, 2 air vehicles, 3 construction, 4 recycling, 5 miscellaneous.

    Parameter(s):
        _permission - Number of the permission [NUMBER, defaults to -1]

    Returns:
        True if the player holds the permission [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_permission", -1, [0]]
];

if !(KPLIB_param_permissions) exitWith {true};

PGVAR(ownPermissions, []) param [_permission, false]
