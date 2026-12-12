/*
    File: fn_enemy_spawnPostUnit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates one garrison unit and places it in a guard post of its sector.

    Parameter(s):
        _holder - Group and spawn position as [group, position] [ARRAY, defaults to []]
        _post - Guard post [OBJECT, defaults to objNull]
        _units - List the unit is added to [ARRAY, defaults to []]

    Returns:
        Nothing
*/

params [
    ["_holder", [], [[]]],
    ["_post", objNull, [objNull]],
    ["_units", [], [[]]]
];

if (!alive _post) exitWith {};

private _unit = [_holder, selectRandom [KPLIB_o_marksman, KPLIB_o_machinegunner], _units] call KPLIB_fnc_enemy_spawnGroupUnit;

if (isNull _unit) exitWith {};

_unit setDir (180 + (getDir _post));
_unit setPos (_post buildingPos 1);
[_unit] call KPLIB_fnc_enemy_addDefender;
