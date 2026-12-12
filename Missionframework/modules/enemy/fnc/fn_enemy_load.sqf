/*
    File: fn_enemy_load.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_persistence_event_load handler. Restores the readiness and the weights.

    Parameter(s):
        _data - Save data [HASHMAP, defaults to an empty hashmap]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_data", createHashMap, [createHashMap]]
];

private _readiness = _data getOrDefault ["enemyReadiness", 0];
private _weights = _data getOrDefault ["weights", WEIGHTS_DEFAULT];

PSVAR(readiness, _readiness);
PSVAR(weights, _weights);

(_data getOrDefault ["enemyCommander", []]) params [["_budget", COMMANDER_START_BUDGET, [0]], ["_levels", [], [[]]], ["_knownFobs", [], [[]]]];

private _fortifications = createHashMapFromArray _levels;

SVAR(budget, _budget);
SVAR(fortifications, _fortifications);
SVAR(knownFobs, _knownFobs);
