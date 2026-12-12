/*
    File: fn_civilian_startPatrols.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the slots of the civilian traffic between the towns and their state machine. Each
        slot keeps one group of walkers or one car on the road near the players.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _patrols = [];

for "_index" from 1 to (ceil KPLIB_civilians_amount) do {
    private _patrol = [] call CBA_fnc_createNamespace;

    _patrol setVariable ["group", grpNull];
    _patrol setVariable ["vehicle", objNull];
    _patrol setVariable ["readyAt", CBA_missionTime + PATROL_REST_MIN + random PATROL_REST_RANDOM];

    _patrols pushBack _patrol;
};

SVAR(patrols, _patrols);

private _stateMachine = [{
    if !([KPLIB_civilianLogic, "patrolTick", PATROL_INTERVAL] call KPLIB_fnc_core_isTickDue) exitWith {[]};

    GVAR(patrols)
}] call CBA_statemachine_fnc_create;

[_stateMachine, {}, {}, {}, "idle"] call CBA_statemachine_fnc_addState;
[_stateMachine, {}, {
    [_this] call KPLIB_fnc_civilian_spawnPatrol;
}, {}, "spawning"] call CBA_statemachine_fnc_addState;
[_stateMachine, {}, {}, {}, "active"] call CBA_statemachine_fnc_addState;

[_stateMachine, "idle", "spawning", {
    CBA_missionTime >= (_this getVariable "readyAt") && {KPLIB_endgame == 0}
}, {}, "due"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "spawning", "active", {
    !isNull (_this getVariable "group")
}, {}, "spawned"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "spawning", "idle", {true}, {}, "noPlace"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "active", "idle", {
    private _group = _this getVariable "group";

    ((units _group) findIf {alive _x}) == -1
    || {([getPos (leader _group), PATROL_PLAYER_RANGE] call KPLIB_fnc_core_getNearbyPlayers) isEqualTo []}
}, {
    [_this] call KPLIB_fnc_civilian_retirePatrol;
}, "gone"] call CBA_statemachine_fnc_addTransition;

SVAR(patrolMachine, _stateMachine);
