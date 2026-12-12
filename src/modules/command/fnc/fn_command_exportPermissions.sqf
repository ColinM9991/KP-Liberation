/*
    File: fn_command_exportPermissions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Stores the permission list shown in the permissions dialog in the local profile.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _display = findDisplay PERMISSIONS_IDD;
private _permissions = values (_display getVariable ["KPLIB_command_permissions", createHashMap]);

profileNamespace setVariable [PERMISSION_EXPORT_KEY, _permissions];
saveProfileNamespace;

[localize "STR_PERMISSIONS_EXPORTED"] call CBA_fnc_notify;
