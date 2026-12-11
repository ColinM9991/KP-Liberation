/*
    File: fn_enemy_createDefenderMachine.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the state machine that releases position holding units. It looks at every local
        defender once per interval, one unit per frame.

    Parameter(s):
        None

    Returns:
        State machine [LOCATION]
*/

#include "..\defines.hpp"

private _stateMachine = [{
    if !([KPLIB_enemyLogic, "defenderTick", DEFENDER_INTERVAL] call KPLIB_fnc_core_isTickDue) exitWith {[]};

    private _defenders = GVAR(defenders) select {alive _x && {local _x} && {!captive _x}};
    SVAR(defenders, _defenders);

    +_defenders
}] call CBA_statemachine_fnc_create;

[_stateMachine, {
    private _target = assignedTarget _this;

    if (!isNull _target) then {
        _this setDir (_this getDir _target);
    };
}, {}, {}, "holding"] call CBA_statemachine_fnc_addState;

[_stateMachine, {}, {
    _this enableAI "PATH";
    _this setUnitPos "AUTO";

    SVAR(defenders, GVAR(defenders) - [_this]);
}, {}, "released"] call CBA_statemachine_fnc_addState;

[_stateMachine, "holding", "released", {
    [_this] call KPLIB_fnc_enemy_isDefenderThreatened
}, {}, "threatened"] call CBA_statemachine_fnc_addTransition;

_stateMachine
