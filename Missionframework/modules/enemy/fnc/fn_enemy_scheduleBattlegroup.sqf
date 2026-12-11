/*
    File: fn_enemy_scheduleBattlegroup.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Schedules the next random battlegroup. After the attack interval and the cooldown since the
        last battlegroup, one spawns when there are enough players, readiness, unit cap and frame rate.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (KPLIB_param_aggressivity <= ATTACK_MIN_AGGRESSIVITY || {KPLIB_endgame isNotEqualTo 0}) exitWith {};

[{
    [{
        CBA_missionTime > GVAR(lastBattlegroupTime) + BATTLEGROUP_COOLDOWN / KPLIB_param_aggressivity
    }, {
        if (
            ([] call KPLIB_fnc_core_getPlayerCount) >= 6 / KPLIB_param_aggressivity
            && {PGVAR(readiness, 0) >= 60 - 5 * KPLIB_param_aggressivity}
            && {([] call KPLIB_fnc_core_getEnemyCount) < KPLIB_cap_battlegroup}
            && {diag_fps > BATTLEGROUP_MIN_FPS}
        ) then {
            ["", (random 100) < BATTLEGROUP_INFANTRY_CHANCE] call KPLIB_fnc_enemy_spawnBattlegroup;
        };

        [] call KPLIB_fnc_enemy_scheduleBattlegroup;
    }] call CBA_fnc_waitUntilAndExecute;
}, [], [] call KPLIB_fnc_enemy_getAttackInterval] call CBA_fnc_waitAndExecute;
