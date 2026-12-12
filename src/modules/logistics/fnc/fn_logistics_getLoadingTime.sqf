/*
    File: fn_logistics_getLoadingTime.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Works out how many convoy updates it takes to load or unload the given resources.

    Parameter(s):
        _resources - [supplies, ammo, fuel] [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Updates needed [NUMBER]
*/

#include "..\defines.hpp"

params [
    ["_resources", [0, 0, 0], [[]], 3]
];

ceil (([_resources] call KPLIB_fnc_logistics_getCrateCount) / CONVOY_CRATES_PER_TICK)
