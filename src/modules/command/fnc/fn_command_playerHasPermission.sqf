/*
    File: fn_command_playerHasPermission.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks on the server if a player holds a permission.

    Parameter(s):
        _player - Player to check [OBJECT, defaults to objNull]
        _permission - Permission key [STRING, defaults to ""]

    Returns:
        True if the player holds the permission [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_player", objNull, [objNull]],
    ["_permission", "", [""]]
];

if (isNull _player) exitWith {false};
if !(KPLIB_param_permissions) exitWith {true};

private _permissions = PGVAR(permissions, []);
private _uid = getPlayerUID _player;
private _index = _permissions findIf {(_x select PERMISSION_UID) isEqualTo _uid};

if (_index isEqualTo -1) exitWith {false};

([_permissions select _index select PERMISSION_FLAGS, [_permissions] call KPLIB_fnc_command_getDefaultFlags] call KPLIB_fnc_command_resolveFlags) getOrDefault [_permission, false]
