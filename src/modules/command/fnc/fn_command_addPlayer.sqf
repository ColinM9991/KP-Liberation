/*
    File: fn_command_addPlayer.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gives a player the default permissions when the player is not known yet.
        Nothing happens while the commander has not saved default permissions.

    Parameter(s):
        _uid - UID of the player [STRING, defaults to ""]
        _name - Name of the player [STRING, defaults to ""]

    Returns:
        True if the player was added [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_uid", "", [""]],
    ["_name", "", [""]]
];

if !(KPLIB_param_permissions) exitWith {false};
if (_uid isEqualTo "" || {_name isEqualTo "__SERVER__"} || {(_uid select [0, 2]) isEqualTo "HC"}) exitWith {false};

private _permissions = PGVAR(permissions, []);
private _defaultIndex = _permissions findIf {(_x select PERMISSION_UID) isEqualTo PERMISSION_DEFAULT_UID};

if (_defaultIndex isEqualTo -1) exitWith {false};
if ((_permissions findIf {(_x select PERMISSION_UID) isEqualTo _uid}) isNotEqualTo -1) exitWith {false};

private _flags = +(_permissions select _defaultIndex select PERMISSION_FLAGS);
private _updated = _permissions + [[_uid, _name, _flags]];

PSVAR(permissions, _updated);

["KPLIB_command_event_permissionsChanged", [_updated]] call CBA_fnc_globalEvent;

true
