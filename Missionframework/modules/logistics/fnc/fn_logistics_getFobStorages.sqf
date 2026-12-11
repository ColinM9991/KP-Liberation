/*
    File: fn_logistics_getFobStorages.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Finds the storage areas of the FOB nearest to a position.

    Parameter(s):
        _position - Position to search the nearest FOB from [ARRAY, defaults to [0, 0, 0]]
        _range - Search range around the FOB [NUMBER, defaults to KPLIB_range_fob]

    Returns:
        Storage areas, empty without a FOB [ARRAY]
*/

params [
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_range", KPLIB_range_fob, [0]]
];

private _fob = [_position] call KPLIB_fnc_getNearestFob;

if (_fob isEqualTo []) exitWith {[]};

(_fob nearObjects _range) select {(_x getVariable ["KPLIB_storage_type", -1]) == 0}
