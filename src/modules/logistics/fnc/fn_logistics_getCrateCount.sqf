/*
    File: fn_logistics_getCrateCount.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Counts the crates needed to hold the given resources.

    Parameter(s):
        _resources - [supplies, ammo, fuel] [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Number of crates [NUMBER]
*/

#include "..\defines.hpp"

params [
    ["_resources", [0, 0, 0], [[]], 3]
];

private _crates = 0;

{
    _crates = _crates + ceil (_x / CRATE_CAPACITY);
} forEach _resources;

_crates
