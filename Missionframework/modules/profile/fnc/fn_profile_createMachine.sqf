/*
    File: fn_profile_createMachine.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the state machine over the profiles.

    Parameter(s):
        None

    Returns:
        State machine [LOCATION]
*/

#include "..\defines.hpp"


private _stateMachine = [{
    {
        _x call CBA_fnc_deleteNamespace;
    } forEach GVAR(removed);

    SVAR(removed, []);

    +GVAR(profiles)
}] call CBA_statemachine_fnc_create;

[_stateMachine, {
    [_this] call KPLIB_fnc_profile_move;
}, {}, {}, "virtual"] call CBA_statemachine_fnc_addState;
[_stateMachine, {
    [_this] call KPLIB_fnc_profile_track;
}, {}, {}, "real"] call CBA_statemachine_fnc_addState;

[_stateMachine, "virtual", "real", {
    [_this] call KPLIB_fnc_profile_exists
    && {[_this, KPLIB_param_profileRange] call KPLIB_fnc_profile_isPlayerNear}
    && {[_this] call ((GVAR(types) get (_this getVariable "type")) getOrDefault ["canSpawn", {true}])}
}, {
    [_this] call KPLIB_fnc_profile_spawn;
}, "playerNear"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "real", "virtual", {
    [_this] call KPLIB_fnc_profile_exists
    && {!([_this getVariable ["group", grpNull]] call KPLIB_fnc_core_isGroupSpawning)}
    && {((units (_this getVariable ["group", grpNull])) findIf {alive _x}) isEqualTo -1}
}, {
    [_this] call KPLIB_fnc_profile_remove;
}, "destroyed"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "real", "virtual", {
    [_this] call KPLIB_fnc_profile_exists
    && {!([_this getVariable ["group", grpNull]] call KPLIB_fnc_core_isGroupSpawning)}
    && {!([_this, KPLIB_param_profileRange + DESPAWN_MARGIN] call KPLIB_fnc_profile_isPlayerNear)}
}, {
    [_this] call KPLIB_fnc_profile_despawn;
}, "playersGone"] call CBA_statemachine_fnc_addTransition;

_stateMachine
