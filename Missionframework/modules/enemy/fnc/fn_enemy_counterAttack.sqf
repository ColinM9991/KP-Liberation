/*
    File: fn_enemy_counterAttack.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sends a battlegroup against a sector the players just captured, if the enemy is ready for it.
        Capitals are always counter attacked, radio towers never. The chance for other sectors grows with the combat readiness.

    Parameter(s):
        _marker - Sector marker [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_marker", "", [""]]
];

if (KPLIB_endgame isNotEqualTo 0 || {_marker in KPLIB_sectors_tower}) exitWith {};
if (([] call KPLIB_fnc_core_getEnemyCount) >= KPLIB_cap_battlegroup) exitWith {};

private _roll = random (150 / (KPLIB_param_difficulty * KPLIB_param_aggressivity));

if (_roll >= (PGVAR(readiness, 0) - 15) && {!(_marker in KPLIB_sectors_capital)}) exitWith {};

[_marker, (random 100) < COUNTER_ATTACK_INFANTRY_CHANCE] call KPLIB_fnc_enemy_spawnBattlegroup;
