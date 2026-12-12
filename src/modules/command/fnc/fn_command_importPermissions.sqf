/*
    File: fn_command_importPermissions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Loads a permission list from the local profile into the permissions dialog. The change applies once saved.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _imported = profileNamespace getVariable [PERMISSION_EXPORT_KEY, []];

if (_imported isEqualTo []) exitWith {
    [localize "STR_PERMISSIONS_NOTHING_TO_IMPORT"] call CBA_fnc_notify;
};

private _display = findDisplay PERMISSIONS_IDD;
private _permissions = _display getVariable ["KPLIB_command_permissions", createHashMap];

{
    _permissions set [_x select PERMISSION_UID, +_x];
} forEach ([_imported] call KPLIB_fnc_command_convertLegacyPermissions);

[_display] call KPLIB_fnc_command_fillPermissions;
[localize "STR_PERMISSIONS_IMPORTED"] call CBA_fnc_notify;
