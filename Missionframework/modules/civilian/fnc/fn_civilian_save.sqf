/*
    File: fn_civilian_save.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_persistence_event_save handler. Stores the civilian reputation and the guerilla strength.

    Parameter(s):
        _data - Save data by key [HASHMAP, defaults to an empty hashmap]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_data", createHashMap, [createHashMap]]
];

_data set ["civRep", PGVAR(reputation, 0)];
_data set ["guerillaStrength", PGVAR(guerillaStrength, 0)];

private _townReputation = GVAR(townReputation);

_data set ["townReputation", (keys _townReputation) apply {[_x, _townReputation get _x]}];
_data set ["civilAffairs", GVAR(civilAffairs) toArray false];
