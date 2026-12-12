/*
    File: fn_enemy_startGarrisonSquad.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sends a garrison squad on its defence waypoints once all its units are spawned.

    Parameter(s):
        _holder - Group and spawn position as [group, position] [ARRAY, defaults to []]
        _position - Position to defend [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Nothing
*/

params [
    ["_holder", [], [[]]],
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

_holder params [
    ["_group", grpNull, [grpNull]]
];

if (isNull _group) exitWith {};

[_group, _position] call KPLIB_fnc_enemy_addDefenceWaypoints;
