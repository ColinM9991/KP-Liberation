/*
    File: fn_command_openPermissions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Opens the permissions dialog with one row for the default permissions, one per connected player
        and one per known player who is not connected. Changes are kept in the dialog until they are saved.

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
_display setVariable ["KPLIB_command_rows", createHashMap];

[_display, PERMISSION_DEFAULT_UID, localize "STR_DEFAULT", 0] call KPLIB_fnc_command_createPermissionRow;

private _row = PERMISSIONS_FIRST_PLAYER_ROW;
private _listed = [PERMISSION_DEFAULT_UID];

{
    private _tag = (squadParams _x) param [0, []] param [0, ""];
    private _name = [format ["[%1] %2", _tag, name _x], name _x] select (_tag isEqualTo "");

    [_display, getPlayerUID _x, _name, _row] call KPLIB_fnc_command_createPermissionRow;

    _listed pushBack (getPlayerUID _x);
    _row = _row + 1;
} forEach (allPlayers - (entities "HeadlessClient_F"));

_row = _row + 1;

{
    if !(_x in _listed) then {
        [_display, _x, _y select PERMISSION_NAME, _row] call KPLIB_fnc_command_createPermissionRow;

        _row = _row + 1;
    };
} forEach _permissions;
