/*
    File: fn_enemy_spawnPostSquad.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Mans every military patrol tower around a position with a marksman or a machine gunner.

    Parameter(s):
        _position - Centre of the sector [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Spawned units [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

private _posts = (nearestObjects [_position, POST_CLASSES, KPLIB_range_sectorCapture, true]) select {alive _x};

if (_posts isEqualTo []) exitWith {[]};

private _group = createGroup [KPLIB_side_enemy, true];
private _units = [];

{
    private _unit = [selectRandom [KPLIB_o_marksman, KPLIB_o_machinegunner], _position, _group] call KPLIB_fnc_core_createManagedUnit;

    _unit setDir (180 + (getDir _x));
    _unit setPos (_x buildingPos 1);
    [_unit] call KPLIB_fnc_enemy_addDefender;

    _units pushBack _unit;
} forEach _posts;

_units
