/*
    File: fn_core_finishSpawn.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Work queue step that ends the spawning of a group and runs its completion code.

    Parameter(s):
        _group - Group that was spawned [GROUP, defaults to grpNull]
        _onDone - Code run with [group, arguments] [CODE, defaults to {}]
        _arguments - Arguments handed to the code [ANY, defaults to []]

    Returns:
        Nothing
*/

params [
    ["_group", grpNull, [grpNull]],
    ["_onDone", {}, [{}]],
    ["_arguments", []]
];

if !([_group] call KPLIB_fnc_core_isGroupSpawning) exitWith {};

_group setVariable ["KPLIB_core_spawning", nil];

[_group, _arguments] call _onDone;
