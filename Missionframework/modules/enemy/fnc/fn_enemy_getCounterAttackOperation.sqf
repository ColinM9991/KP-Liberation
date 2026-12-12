/*
    File: fn_enemy_getCounterAttackOperation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Builds the definition of the counter attack operation: a battlegroup against a sector the players just captured.

    Parameter(s):
        None

    Returns:
        Operation definition [HASHMAP]
*/

#include "..\defines.hpp"


createHashMapFromArray [
    ["cost", COUNTER_ATTACK_COST],
    ["journal", "STR_JOURNAL_COUNTER_ATTACK"],
    ["getPreparation", {COUNTER_ATTACK_DELAY}],
    ["getTargets", {[]}],
    ["getScore", {
        params [["_marker", "", [""]]];

        private _sectorType = [_marker] call KPLIB_fnc_campaign_getSectorType;

        if (_sectorType in ["", "tower"]) exitWith {0};
        if (_sectorType isEqualTo "capital") exitWith {1};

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
