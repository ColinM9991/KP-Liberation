/*
    File: fn_command_addGarrisonAction.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_core_event_playerSpawned handler on clients. Adds the action to manage the garrison of a held sector.

    Parameter(s):
        _player - Spawned player unit [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_player", objNull, [objNull]]
];

[
    _player,
    "sectorGarrison",
    localize "STR_GARRISON_ACTION",
    {[] call KPLIB_fnc_command_openGarrison;},
    "
        alive _originalTarget
        && {(_originalTarget getVariable ['KPLIB_command_garrisonSector', '']) isNotEqualTo ''}
        && {_originalTarget getVariable ['KPLIB_hasDirectAccess', false] || {['garrison'] call KPLIB_fnc_command_hasPermission}}
    ",
    GARRISON_ACTION_PRIORITY,
    "#FF8000"
] call KPLIB_fnc_core_addPlayerAction;
