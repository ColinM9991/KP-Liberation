/*
    File: fn_core_spawnDefenders.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns a friendly squad to defend an attacked position, when defenders are enabled in the settings.
        The squad switches to combat behaviour shortly after it spawned.

    Parameter(s):
        _position - Position to defend [ARRAY, defaults to [0, 0, 0]]
        _classes - Unit classnames of the squad [ARRAY, defaults to []]

    Returns:
        Defender squad, grpNull when defenders are disabled [GROUP]
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_classes", [], [[]]]
];

if !(KPLIB_param_bluforDefenders) exitWith {grpNull};

private _group = createGroup [KPLIB_side_player, true];

{
    [_x, _position, _group] call KPLIB_fnc_core_createManagedUnit;
} forEach _classes;

[{_this setBehaviour "COMBAT";}, _group, DEFENDER_COMBAT_DELAY] call CBA_fnc_waitAndExecute;

_group
