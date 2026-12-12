/*
    File: fn_enemy_spawnBattlegroupSquad.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns one infantry squad of a battlegroup and sends it against the players, then schedules the
        next squad. One squad per step keeps the spawn out of a single frame.

    Parameter(s):
        _position - Position to spawn at [ARRAY, defaults to [0, 0, 0]]
        _classes - Unit classes to pick from [ARRAY, defaults to []]
        _remaining - Squads still to spawn [NUMBER, defaults to 0]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_classes", [], [[]]],
    ["_remaining", 0, [0]]
];

if (_remaining <= 0 || {_classes isEqualTo []}) exitWith {
    ["stats_hostile_battlegroups"] call KPLIB_fnc_campaign_addStat;
};

private _group = createGroup [KPLIB_side_enemy, true];

for "_member" from 1 to BATTLEGROUP_SQUAD_SIZE do {
    [selectRandom _classes, _position, _group] call KPLIB_fnc_core_createManagedUnit;
};

[_group] call KPLIB_fnc_enemy_enableLambsReinforcements;
[_group] call KPLIB_fnc_enemy_directBattlegroup;

[KPLIB_fnc_enemy_spawnBattlegroupSquad, [_position, _classes, _remaining - 1], BATTLEGROUP_SPAWN_INTERVAL] call CBA_fnc_waitAndExecute;
