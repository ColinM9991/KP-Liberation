/*
    File: fn_campaign_save.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds the sectors held by the players to the save data.

    Parameter(s):
        _data - Save data by key [HASHMAP, defaults to an empty hashmap]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_data", createHashMap, [createHashMap]]
];

_data set ["sectorsPlayer", PGVAR(playerSectors, [])];
_data set ["stats", [] call KPLIB_fnc_campaign_getStats];
_data set ["sectorTowers", GVAR(towers) toArray false];
_data set ["vehicleUnlocks", PGVAR(vehicleUnlocks, [])];
_data set ["journal", GVAR(journal)];
_data set ["session", GVAR(session)];
_data set ["playerGarrisons", PGVAR(playerGarrisons, [])];
