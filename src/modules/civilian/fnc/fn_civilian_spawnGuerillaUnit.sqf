/*
    File: fn_civilian_spawnGuerillaUnit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates one guerilla fighter in a group and equips it for the guerilla strength tier.

    Parameter(s):
        _group - Group the fighter joins [GROUP, defaults to grpNull]
        _position - Spawn position [ARRAY, defaults to [0, 0, 0]]
        _tier - Guerilla strength tier [NUMBER, defaults to 0]

    Returns:
        Created unit, objNull when the group is gone [OBJECT]
*/

params [
    ["_group", grpNull, [grpNull]],
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_tier", 0, [0]]
];

if (isNull _group) exitWith {objNull};

private _unit = [selectRandom KPLIB_r_units, _position, _group, "PRIVATE", 5] call KPLIB_fnc_core_createManagedUnit;

[_unit, _tier] call KPLIB_fnc_civilian_equipGuerilla;

_unit
