/*
    File: fn_civilian_createAmbushMachine.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the state machine over the ambushes of this machine. The guerillas stay hidden
        until players come close, attack, and withdraw once the players have left the town.

    Parameter(s):
        None

    Returns:
        State machine [LOCATION]
*/

#include "..\defines.hpp"

private _stateMachine = [{
    if !([KPLIB_civilianLogic, "ambushTick", AMBUSH_INTERVAL] call KPLIB_fnc_core_isTickDue) exitWith {[]};

    +GVAR(ambushes)
}] call CBA_statemachine_fnc_create;

private _isOver = {
    isNull (_this getVariable "group")
    || {!([_this getVariable "sector", true, _this getVariable "createdAt"] call KPLIB_fnc_civilian_isSectorHot)}
};

[_stateMachine, {}, {}, {}, "hidden"] call CBA_statemachine_fnc_addState;
[_stateMachine, {}, {}, {}, "attacking"] call CBA_statemachine_fnc_addState;
[_stateMachine, {}, {
    SVAR(ambushes, GVAR(ambushes) - [_this]);

    [{
        {
            deleteVehicle _x;
        } forEach ((units _this) select {alive _x});
    }, _this getVariable "group", AMBUSH_WITHDRAW_DELAY] call CBA_fnc_waitAndExecute;

    _this call CBA_fnc_deleteNamespace;
}, {}, "withdrawn"] call CBA_statemachine_fnc_addState;

[_stateMachine, "hidden", "withdrawn", _isOver, {}, "calmedHidden"] call CBA_statemachine_fnc_addTransition;
[_stateMachine, "attacking", "withdrawn", _isOver, {}, "calmedAttacking"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "hidden", "attacking", {
    private _leader = leader (_this getVariable "group");

    ((_leader nearEntities ["Land", AMBUSH_TRIGGER_RANGE]) findIf {alive _x && {side _x == KPLIB_side_player}}) > -1
}, {
    [_this getVariable "group", _this getVariable "sector"] call KPLIB_fnc_civilian_launchAmbush;
}, "discovered"] call CBA_statemachine_fnc_addTransition;

_stateMachine
