/*
    File: fn_enemy_spawnBuildingUnit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates one garrison unit and places it on a random free building position of its sector, where it
        holds until it is threatened.

    Parameter(s):
        _holder - Group and spawn position as [group, position] [ARRAY, defaults to []]
        _classes - Classes to pick the unit from [ARRAY, defaults to []]
        _positions - Free building positions, the used one is removed [ARRAY, defaults to []]
        _sector - Sector marker [STRING, defaults to ""]
        _units - List the unit is added to [ARRAY, defaults to []]

    Returns:
        Nothing
*/

params [
    ["_holder", [], [[]]],
    ["_classes", [], [[]]],
    ["_positions", [], [[]]],
    ["_sector", "", [""]],
    ["_units", [], [[]]]
];

if (_positions isEqualTo [] || {_classes isEqualTo []}) exitWith {};

private _unit = [_holder, selectRandom _classes, _units] call KPLIB_fnc_enemy_spawnGroupUnit;

if (isNull _unit) exitWith {};

_unit setDir (random 360);
_unit setPos (_positions deleteAt (floor (random (count _positions))));
[_unit, _sector] call KPLIB_fnc_enemy_addDefender;
