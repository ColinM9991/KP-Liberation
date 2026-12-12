/*
    File: fn_civilian_createIedMachine.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the state machine over the IED sites. A site is placed in the world while players are near and taken out again when they leave.

    Parameter(s):
        None

    Returns:
        State machine [LOCATION]
*/

#include "..\defines.hpp"

private _stateMachine = [{
    if !([KPLIB_civilianLogic, "iedTick", IED_INTERVAL] call KPLIB_fnc_core_isTickDue) exitWith {[]};

    +GVAR(iedSites)
}] call CBA_statemachine_fnc_create;

[_stateMachine, {}, {}, {}, "virtual"] call CBA_statemachine_fnc_addState;
[_stateMachine, {
    [_this] call KPLIB_fnc_civilian_updateIedSite;
}, {}, {}, "real"] call CBA_statemachine_fnc_addState;
[_stateMachine, {}, {
    [_this] call KPLIB_fnc_civilian_removeIedSite;
}, {}, "spent"] call CBA_statemachine_fnc_addState;

[_stateMachine, "virtual", "real", {
    ([_this getVariable "position", IED_SITE_RANGE] call KPLIB_fnc_core_getNearbyPlayers) isNotEqualTo []
}, {
    [_this] call KPLIB_fnc_civilian_spawnIedSite;
}, "playersNear"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "virtual", "spent", {
    _this getVariable "isSpent"
    || {(_this getVariable "expiresAt") > 0 && {CBA_missionTime > (_this getVariable "expiresAt")}}
}, {}, "expired"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "real", "spent", {
    _this getVariable "isSpent"
}, {}, "spent"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "real", "virtual", {
    ([_this getVariable "position", IED_SITE_RANGE + IED_SITE_MARGIN] call KPLIB_fnc_core_getNearbyPlayers) isEqualTo []
}, {
    [_this] call KPLIB_fnc_civilian_despawnIedSite;
}, "playersGone"] call CBA_statemachine_fnc_addTransition;

_stateMachine
