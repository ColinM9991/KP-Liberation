/*
    File: fn_fob_load.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Restores the FOBs from the loaded save data.

    Parameter(s):
        _data - Loaded save data by key [HASHMAP, defaults to an empty hashmap]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_data", createHashMap, [createHashMap]]
];

private _fobs = _data getOrDefault ["fobs", []];

PSVAR(fobs, _fobs);

{
    [_x] call KPLIB_fnc_fob_addSite;
} forEach _fobs;

private _clearances = _data getOrDefault ["clearances", []];

SVAR(clearances, createHashMapFromArray _clearances);

{
    _x call KPLIB_fnc_core_clearTerrain;
} forEach _clearances;

[_data] call KPLIB_fnc_fob_loadObjects;
