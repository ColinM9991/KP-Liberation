/*
    File: fn_enemy_getCounterAttackOperation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Builds the definition of the counter attack operation: a battlegroup against a sector the players
        just captured. It is planned from the capture, not from the planning step, so it offers no targets.
        The readier the enemy, the likelier it answers. A capital is always answered.

    Parameter(s):
        None

    Returns:
        Operation definition [HASHMAP]
*/

#include "..\defines.hpp"


createHashMapFromArray [
    ["cost", COUNTER_ATTACK_COST],
    ["getPreparation", {COUNTER_ATTACK_DELAY}],
    ["getTargets", {[]}],
    ["getScore", {
        params [["_marker", "", [""]]];

        if (_marker isEqualTo "" || {_marker in KPLIB_sectors_tower}) exitWith {0};
        if (_marker in KPLIB_sectors_capital) exitWith {1};

        private _roll = random (150 / (KPLIB_param_difficulty * KPLIB_param_aggressivity));

        [0, 1] select (_roll < ([] call KPLIB_fnc_enemy_getReadiness) - 15)
    }],
    ["launch", {
        params [["_marker", "", [""]]];

        if (([] call KPLIB_fnc_core_getEnemyCount) >= KPLIB_cap_battlegroup) exitWith {false};

        [_marker, (random 100) < COUNTER_ATTACK_INFANTRY_CHANCE] call KPLIB_fnc_enemy_spawnBattlegroup;

        true
    }]
]
