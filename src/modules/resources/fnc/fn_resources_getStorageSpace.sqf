/*
    File: fn_resources_getStorageSpace.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Counts the free crate positions of the given storage areas.

    Parameter(s):
        _storages - Storage areas [ARRAY, defaults to []]

    Returns:
        Free crate positions [NUMBER]
*/

params [
    ["_storages", [], [[]]]
];

private _space = 0;

{
    _space = _space + count (([_x] call KPLIB_fnc_resources_getStoragePositions) select 0) - count attachedObjects _x;
} forEach _storages;

_space
