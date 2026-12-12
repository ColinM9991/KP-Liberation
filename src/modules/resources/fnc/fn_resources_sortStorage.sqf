/*
    File: fn_resources_sortStorage.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Merges the crates of a storage area into as few full crates as possible, sorted by resource.

    Parameter(s):
        _storage - Storage area to sort [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

params [
    ["_storage", objNull, [objNull]]
];

private _amounts = [_storage] call KPLIB_fnc_resources_getStoredAmounts;

{
    detach _x;
    deleteVehicle _x;
} forEach attachedObjects _storage;

[KPLIB_fnc_resources_fillStorage, _amounts + [_storage]] call CBA_fnc_execNextFrame;
