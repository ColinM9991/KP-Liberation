/*
    File: fn_core_spawnUnits.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns the units of a group one at a time on the work queue.

    Parameter(s):
        _group - Group the units join [GROUP, defaults to grpNull]
        _specs - Units as [class, position, rank, placement], rank and placement optional [ARRAY, defaults to []]
        _onUnit - Code run for each unit with [unit, arguments, index] [CODE, defaults to {}]
        _onDone - Code run after the last unit with [group, arguments] [CODE, defaults to {}]
        _arguments - Arguments handed to both codes [ANY, defaults to []]

    Returns:
        Nothing
*/

params [
    ["_group", grpNull, [grpNull]],
    ["_specs", [], [[]]],
    ["_onUnit", {}, [{}]],
    ["_onDone", {}, [{}]],
    ["_arguments", []]
];

if (isNull _group) exitWith {};

_group setVariable ["KPLIB_core_spawning", true];

private _steps = [];

{
    _steps pushBack [KPLIB_fnc_core_spawnUnit, [_group, _x, _onUnit, _arguments, _forEachIndex]];
} forEach _specs;

_steps pushBack [KPLIB_fnc_core_finishSpawn, [_group, _onDone, _arguments]];

[_steps] call KPLIB_fnc_core_runSteps;
