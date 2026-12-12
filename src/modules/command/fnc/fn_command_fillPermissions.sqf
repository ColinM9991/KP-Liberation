/*
    File: fn_command_fillPermissions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Fills the permissions dialog with the rows that match the search text and the online filter.

    Parameter(s):
        _display - Permissions dialog [DISPLAY, defaults to displayNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_display", displayNull, [displayNull]]
];

if (isNull _display) exitWith {};

{
    ctrlDelete _x;
} forEach (_display getVariable ["KPLIB_command_controls", []]);

_display setVariable ["KPLIB_command_controls", []];
_display setVariable ["KPLIB_command_rows", createHashMap];

[_display] call KPLIB_fnc_command_createPermissionHeader;

private _search = toLower ctrlText (_display displayCtrl PERMISSIONS_SEARCH_IDC);
private _onlineOnly = cbChecked (_display displayCtrl PERMISSIONS_ONLINE_IDC);
private _permissions = _display getVariable "KPLIB_command_permissions";
private _row = 0;
private _listed = [PERMISSION_DEFAULT_UID];
private _matches = {_search isEqualTo "" || {_search in toLower _this}};

[_display, PERMISSION_DEFAULT_UID, localize "STR_PERMISSIONS_DEFAULT", _row, true] call KPLIB_fnc_command_createPermissionRow;
_row = _row + 1;

{
    private _tag = (squadParams _x) param [0, []] param [0, ""];
    private _name = [format ["[%1] %2", _tag, name _x], name _x] select (_tag isEqualTo "");

    _listed pushBack (getPlayerUID _x);

    if (_name call _matches) then {
        [_display, getPlayerUID _x, _name, _row] call KPLIB_fnc_command_createPermissionRow;
        _row = _row + 1;
    };
} forEach (allPlayers - (entities "HeadlessClient_F"));

if (_onlineOnly) exitWith {};

{
    private _name = _y select PERMISSION_NAME;

    if (!(_x in _listed) && {_name call _matches}) then {
        [_display, _x, _name, _row, true] call KPLIB_fnc_command_createPermissionRow;
        _row = _row + 1;
    };
} forEach _permissions;
