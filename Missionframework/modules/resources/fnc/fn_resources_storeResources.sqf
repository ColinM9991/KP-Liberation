/*
    File: fn_resources_storeResources.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates crates for the given resources and stores them in the given storage areas, filling one
        storage area after the other. Resources that do not fit are not stored.

    Parameter(s):
        _storages - Storage areas [ARRAY, defaults to []]
        _resources - [supplies, ammo, fuel] to store [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Resources that did not fit as [supplies, ammo, fuel] [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_storages", [], [[]]],
    ["_resources", [0, 0, 0], [[]], 3]
];

private _remaining = +_resources;

{
    private _storage = _x;
    private _space = [[_storage]] call KPLIB_fnc_resources_getStorageSpace;

    {
        while {_space > 0 && {(_remaining select _forEachIndex) > 0}} do {
            private _amount = CRATE_CAPACITY min (_remaining select _forEachIndex);
            private _crate = [_x, _amount, getPos _storage] call KPLIB_fnc_resources_createCrate;

            [_crate, _storage] call KPLIB_fnc_resources_storeCrate;
            _remaining set [_forEachIndex, (_remaining select _forEachIndex) - _amount];
            _space = _space - 1;
        };
    } forEach KPLIB_crates;

    if (_remaining isEqualTo [0, 0, 0]) then {break};
} forEach _storages;

_remaining
