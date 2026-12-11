/*
    File: fn_enemy_createPatrolMachine.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the state machine over the patrol slots. A slot is idle until its patrol is due,
        spawns it, follows it while it is active and rests after the patrol is gone.

    Parameter(s):
        None

    Returns:
        State machine [LOCATION]
*/

#include "..\defines.hpp"

private _stateMachine = [{
    if !([KPLIB_enemyLogic, "patrolTick", PATROL_INTERVAL] call KPLIB_fnc_core_isTickDue) exitWith {[]};

    GVAR(patrols)
}] call CBA_statemachine_fnc_create;

[_stateMachine, {}, {}, {}, "idle"] call CBA_statemachine_fnc_addState;
[_stateMachine, {}, {
    [_this] call KPLIB_fnc_enemy_spawnPatrol;
}, {}, "spawning"] call CBA_statemachine_fnc_addState;
[_stateMachine, {}, {}, {}, "active"] call CBA_statemachine_fnc_addState;

[_stateMachine, "idle", "spawning", {
    CBA_missionTime >= (_this getVariable "readyAt")
    && {count ([] call KPLIB_fnc_campaign_getPlayerSectors) >= PATROL_MIN_SECTORS}
    && {([] call KPLIB_fnc_enemy_getReadiness) >= (_this getVariable "readiness") / KPLIB_param_difficulty}
    && {([] call KPLIB_fnc_core_getEnemyCount) <= KPLIB_cap_patrol}
}, {}, "due"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "spawning", "active", {
    !isNull (_this getVariable "group")
}, {}, "spawned"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "spawning", "idle", {true}, {}, "noSpawnPoint"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "active", "idle", {
    (units (_this getVariable "group")) isEqualTo []
}, {
    [_this, false] call KPLIB_fnc_enemy_retirePatrol;
}, "destroyed"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "active", "idle", {
    CBA_missionTime - (_this getVariable "startedAt") > PATROL_LIFETIME
    && {([getPos (leader (_this getVariable "group")), PATROL_PLAYER_RANGE, KPLIB_side_player] call KPLIB_fnc_core_getUnitsCount) == 0}
}, {
    [_this, true] call KPLIB_fnc_enemy_retirePatrol;
}, "expired"] call CBA_statemachine_fnc_addTransition;

_stateMachine
