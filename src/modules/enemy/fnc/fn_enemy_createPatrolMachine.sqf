/*
    File: fn_enemy_createPatrolMachine.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the state machine of the patrol slots.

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
    [_this] call KPLIB_fnc_enemy_createPatrol;
}, {}, "spawning"] call CBA_statemachine_fnc_addState;
[_stateMachine, {
    [_this] call KPLIB_fnc_enemy_updatePatrolJob;
}, {}, {}, "active"] call CBA_statemachine_fnc_addState;

[_stateMachine, "idle", "spawning", {
    CBA_missionTime >= (_this getVariable "readyAt")
    && {
        GVAR(orphanPatrols) isNotEqualTo []
        || {
            count ([] call KPLIB_fnc_campaign_getPlayerSectors) >= PATROL_MIN_SECTORS
            && {([] call KPLIB_fnc_enemy_getReadiness) >= (_this getVariable "readiness") / KPLIB_param_difficulty}
        }
    }
}, {}, "due"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "spawning", "active", {
    [_this getVariable "profile"] call KPLIB_fnc_profile_exists
}, {}, "created"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "spawning", "idle", {true}, {}, "noSpawnPoint"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "active", "idle", {
    !([_this getVariable "profile"] call KPLIB_fnc_profile_exists)
}, {
    [_this] call KPLIB_fnc_enemy_retirePatrol;
}, "destroyed"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "active", "idle", {
    CBA_missionTime - (_this getVariable "startedAt") > PATROL_LIFETIME
    && {!([_this getVariable "profile", "isReal", false] call KPLIB_fnc_profile_get)}
    && {(([_this getVariable "profile"] call KPLIB_fnc_enemy_getPatrolJob) select 0) in ["patrol", "reinforce"]}
}, {
    [_this] call KPLIB_fnc_enemy_retirePatrol;
}, "expired"] call CBA_statemachine_fnc_addTransition;

_stateMachine
