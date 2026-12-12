/*
    File: fn_resources_getStoragePositions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the crate positions of a storage area and the distance at which crates are unloaded.

    Parameter(s):
        _storage - Storage area [OBJECT, defaults to objNull]

    Returns:
        Relative crate positions and unload distance [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_storage", objNull, [objNull]]
];

switch (typeOf _storage) do {
    case KPLIB_b_smallStorage: {[KPLIB_small_storage_positions, STORAGE_UNLOAD_DISTANCE_SMALL]};
    case KPLIB_b_largeStorage: {[KPLIB_large_storage_positions, STORAGE_UNLOAD_DISTANCE_LARGE]};
    default {[[], 0]};
}
