/*
    File: fn_enemy_save.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_persistence_event_save handler. Stores the readiness and the weights.

    Parameter(s):
        _data - Save data to fill [HASHMAP, defaults to an empty hashmap]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_data", createHashMap, [createHashMap]]
];

_data set ["enemyReadiness", PGVAR(readiness, 0)];
_data set ["weights", PGVAR(weights, WEIGHTS_DEFAULT)];
_data set ["enemyCommander", [GVAR(budget), GVAR(fortifications) toArray false, GVAR(knownFobs), GVAR(garrisonRecords) toArray false]];
