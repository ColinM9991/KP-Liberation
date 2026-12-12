/*
    File: fn_enemy_spawnGroupUnit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates one enemy unit for a group that is spawned over several steps. The steps of a group share a
        holder with the group and its spawn position. The group is created with its first unit, and nothing
        is spawned while the holder has no position.

    Parameter(s):
        _holder - Group and spawn position as [group, position] [ARRAY, defaults to []]
        _class - Class of the unit [STRING, defaults to ""]
        _units - List the unit is added to [ARRAY, defaults to []]

    Returns:
        Created unit, objNull when nothing was spawned [OBJECT]
*/

params [
    ["_holder", [], [[]]],
    ["_class", "", [""]],
    ["_units", [], [[]]]
];

_holder params [
    ["_group", grpNull, [grpNull]],
    ["_position", [], [[]]]
];

if (_position isEqualTo [] || {_class isEqualTo ""}) exitWith {objNull};

if (isNull _group) then {
    _group = createGroup [KPLIB_side_enemy, true];
    _holder set [0, _group];
};

private _unit = [_class, _position, _group] call KPLIB_fnc_core_createManagedUnit;

_units pushBack _unit;

_unit
