/*
    File: fn_resources_getFobStorages.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Finds the storage areas of a FOB.

    Parameter(s):
        _fob - FOB position [ARRAY, defaults to []]
        _range - Search range around the FOB [NUMBER, defaults to KPLIB_range_fob]

    Returns:
        Storage areas [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_fob", [], [[]]],
    ["_range", KPLIB_range_fob, [0]]
];

if (_fob isEqualTo []) exitWith {[]};

(nearestObjects [_fob, KPLIB_storageBuildings, _range]) select {(_x getVariable ["KPLIB_storage_type", -1]) == STORAGE_TYPE_FOB}
