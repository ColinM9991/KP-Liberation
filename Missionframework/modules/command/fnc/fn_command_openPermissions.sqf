/*
    File: fn_command_openPermissions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Opens the permissions dialog.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

createDialog "liberation_permissions";

private _display = findDisplay PERMISSIONS_IDD;
private _permissions = createHashMap;

{
    _permissions set [_x select PERMISSION_UID, +_x];
} forEach PGVAR(permissions, []);

_display setVariable ["KPLIB_command_permissions", _permissions];

(_display displayCtrl PERMISSIONS_SEARCH_IDC) ctrlAddEventHandler ["EditChanged", {
    [ctrlParent (_this select 0)] call KPLIB_fnc_command_fillPermissions;
}];
(_display displayCtrl PERMISSIONS_ONLINE_IDC) ctrlAddEventHandler ["CheckedChanged", {
    [ctrlParent (_this select 0)] call KPLIB_fnc_command_fillPermissions;
}];

[_display] call KPLIB_fnc_command_fillPermissions;
