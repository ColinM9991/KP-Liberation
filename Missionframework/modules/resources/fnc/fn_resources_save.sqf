/*
    File: fn_resources_save.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_persistence_event_save handler. Adds the production sites and their facilities to the save data.

    Parameter(s):
        _data - Save data to fill [HASHMAP, defaults to empty hashmap]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_data", createHashMap, [createHashMap]]
];

_data set ["production", PGVAR(production, [])];
_data set ["productionMarkers", PGVAR(productionMarkers, [])];
