/*
    File: fn_command_setPermissions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_command_event_permissionsChangeRequested handler on the server. Replaces the permission list when a player with commander access sends one.

    Parameter(s):
        _permissions - Permission entries [ARRAY, defaults to []]
        _player - Player who sent the change [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_permissions", [], [[]]],
    ["_player", objNull, [objNull]]
];

if !([_player] call KPLIB_fnc_command_hasDirectAccess) exitWith {
    [format ["Permission change from %1 refused", name _player], "COMMAND"] call KPLIB_fnc_core_log;
};

private _valid = _permissions select {
    _x params [["_uid", "", [""]], ["_name", "", [""]], ["_flags", [], [[]]]];

    _uid isNotEqualTo "" && {(_flags findIf {!(_x isEqualTypeArray ["", true])}) isEqualTo -1}
};

PSVAR(permissions, _valid);

[] call KPLIB_fnc_command_addConnectedPlayers;

["KPLIB_command_event_permissionsChanged", [PGVAR(permissions, [])]] call CBA_fnc_globalEvent;
