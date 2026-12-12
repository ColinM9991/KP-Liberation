/*
    File: fn_enemy_reserveSpawnPoint.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Keeps the enemy from spawning at a spawn point that is used by something else, and near the
        position of the current secondary objective.

    Parameter(s):
        _marker - Spawn point marker that is taken, "" for none [STRING, defaults to ""]
        _objective - Position enemy spawns stay away from, [] to keep the current one [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_marker", "", [""]],
    ["_objective", [], [[]]]
];

if (_marker isNotEqualTo "") then {
    GVAR(reservedSpawnPoints) pushBackUnique _marker;
};

if (_objective isNotEqualTo []) then {
    SVAR(objectivePosition, _objective);
};
