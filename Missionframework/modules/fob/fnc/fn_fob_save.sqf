/*
    File: fn_fob_save.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds the FOBs to the save data.

    Parameter(s):
        _data - Save data by key [HASHMAP, defaults to an empty hashmap]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_data", createHashMap, [createHashMap]]
];

_data set ["fobs", PGVAR(fobs, [])];
_data set ["clearances", GVAR(clearances) toArray false];

[_data] call KPLIB_fnc_fob_saveObjects;
