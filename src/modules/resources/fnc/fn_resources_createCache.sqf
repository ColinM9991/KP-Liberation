/*
    File: fn_resources_createCache.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Create code of the weapons cache sector objective.

    Parameter(s):
        _marker - Sector [STRING, defaults to ""]
        _spot - Position [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Cache [OBJECT]
*/

#include "..\defines.hpp"

params [
    ["_marker", "", [""]],
    ["_spot", [0, 0, 0], [[]]]
];

private _cache = createVehicle [CACHE_CLASS, _spot, [], 0, "CAN_COLLIDE"];

_cache setDir (random 360);
_cache setPosATL _spot;
clearWeaponCargoGlobal _cache;
clearMagazineCargoGlobal _cache;

_cache
