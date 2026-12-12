/*
    File: fn_resources_fillStorage.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Fills a storage area with crates for the given amounts of resources.

    Parameter(s):
        _supplies  - Amount of supplies [NUMBER, defaults to 0]
        _ammo      - Amount of ammo [NUMBER, defaults to 0]
        _fuel      - Amount of fuel [NUMBER, defaults to 0]
        _storage   - Storage area to fill [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_supplies", 0, [0]],
    ["_ammo", 0, [0]],
    ["_fuel", 0, [0]],
    ["_storage", objNull, [objNull]]
];

private _position = getPosATL _storage;

{
    private _class = CRATE_CLASSES select _forEachIndex;
    private _remaining = _x;

    while {_remaining > 0} do {
        private _amount = _remaining min CRATE_CAPACITY;
        _remaining = _remaining - _amount;

        [[_class, _amount, _position] call KPLIB_fnc_resources_createCrate, _storage] call KPLIB_fnc_resources_storeCrate;
    };
} forEach [_supplies, _ammo, _fuel];
