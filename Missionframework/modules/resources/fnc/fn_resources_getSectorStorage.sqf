/*
    File: fn_resources_getSectorStorage.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Finds the sector storage of a production site.

    Parameter(s):
        _sector - Sector marker [STRING, defaults to ""]

    Returns:
        Sector storage, objNull when the sector has none [OBJECT]
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]]
];

private _storages = nearestObjects [markerPos _sector, [KPLIB_b_smallStorage], PRODUCTION_STORAGE_SEARCH_RADIUS];

[_storages, _storages findIf {(_x getVariable ["KPLIB_storage_type", -1]) == STORAGE_TYPE_SECTOR}, objNull] call KPLIB_fnc_core_selectOrDefault
