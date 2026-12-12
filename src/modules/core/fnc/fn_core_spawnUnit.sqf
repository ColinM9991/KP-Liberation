/*
    File: fn_core_spawnUnit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Work queue step that spawns one unit of a group that is being spawned.

    Parameter(s):
        _group - Group the unit joins [GROUP, defaults to grpNull]
        _spec - Unit as [class, position, rank, placement] [ARRAY, defaults to []]
        _onUnit - Code run with [unit, arguments, index] [CODE, defaults to {}]
        _arguments - Arguments handed to the code [ANY, defaults to []]
        _index - Index of the unit in the group's list [NUMBER, defaults to 0]

    Returns:
        Nothing
*/

params [
    ["_group", grpNull, [grpNull]],
    ["_spec", [], [[]]],
    ["_onUnit", {}, [{}]],
    ["_arguments", []],
    ["_index", 0, [0]]
];

if !([_group] call KPLIB_fnc_core_isGroupSpawning) exitWith {};

_spec params [
    ["_class", "", [""]],
    ["_position", [0, 0, 0], [[], objNull, grpNull], [2, 3]],
    ["_rank", "PRIVATE", [""]],
    ["_placement", 0, [0]]
];

private _unit = [_class, _position, _group, _rank, _placement] call KPLIB_fnc_core_createManagedUnit;

[_unit, _arguments, _index] call _onUnit;
