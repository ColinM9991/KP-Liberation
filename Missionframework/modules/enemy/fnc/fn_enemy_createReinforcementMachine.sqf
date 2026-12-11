/*
    File: fn_enemy_createReinforcementMachine.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the state machine over the watched garrisons. A garrison holds until it has lost
        enough units, calls the nearest enemy radio tower, and the reinforcements arrive after a
        delay that grows with the distance to that tower.

    Parameter(s):
        None

    Returns:
        State machine [LOCATION]
*/

#include "..\defines.hpp"

private _stateMachine = [{
    if !([KPLIB_enemyLogic, "reinforcementTick", REINFORCEMENT_INTERVAL] call KPLIB_fnc_core_isTickDue) exitWith {[]};

    +GVAR(reinforcementRequests)
}] call CBA_statemachine_fnc_create;

[_stateMachine, {}, {}, {}, "holding"] call CBA_statemachine_fnc_addState;
[_stateMachine, {}, {
    [_this] call KPLIB_fnc_enemy_planReinforcements;
}, {}, "calling"] call CBA_statemachine_fnc_addState;
[_stateMachine, {}, {}, {}, "arriving"] call CBA_statemachine_fnc_addState;
[_stateMachine, {}, {
    SVAR(reinforcementRequests, GVAR(reinforcementRequests) - [_this]);
    _this call CBA_fnc_deleteNamespace;
}, {}, "finished"] call CBA_statemachine_fnc_addState;

[_stateMachine, "holding", "finished", {
    !((_this getVariable "marker") in ([] call KPLIB_fnc_campaign_getActiveSectors))
}, {}, "deactivated"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "holding", "calling", {
    private _marker = _this getVariable "marker";

    _marker in KPLIB_sectors_capital
    || {
        ([markerPos _marker, KPLIB_range_sectorCapture, KPLIB_side_enemy] call KPLIB_fnc_core_getUnitsCount)
        < (_this getVariable "garrison") * REINFORCEMENT_LOSS_SHARE
    }
}, {}, "weakened"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "calling", "finished", {
    private _tower = _this getVariable "tower";
    private _playerSectors = [] call KPLIB_fnc_campaign_getPlayerSectors;

    _tower isEqualTo "" || {_tower in _playerSectors} || {(_this getVariable "marker") in _playerSectors}
}, {}, "cancelled"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "calling", "arriving", {
    CBA_missionTime >= (_this getVariable "calledAt")
}, {
    _this setVariable ["arrivesAt", CBA_missionTime + REINFORCEMENT_ARRIVAL_DELAY];
}, "answered"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "arriving", "finished", {
    CBA_missionTime >= (_this getVariable "arrivesAt")
}, {
    [_this getVariable "marker", _this getVariable "tower"] call KPLIB_fnc_enemy_sendReinforcements;
}, "arrived"] call CBA_statemachine_fnc_addTransition;

_stateMachine
