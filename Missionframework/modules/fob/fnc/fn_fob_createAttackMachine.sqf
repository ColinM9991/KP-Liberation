/*
    File: fn_fob_createAttackMachine.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the state machine every FOB runs through on the server.
        A FOB is held until the enemy controls it, then contested, defending and vulnerable, and finally lost or defended.
Only one sector or FOB is attacked at a time.

    Parameter(s):
        None

    Returns:
        State machine [LOCATION]
*/

#include "..\defines.hpp"

private _stateMachine = [{GVAR(sites)}, true] call CBA_statemachine_fnc_create;

[_stateMachine, KPLIB_fnc_fob_scanSite, KPLIB_fnc_fob_enterState, {}, "held"] call CBA_statemachine_fnc_addState;

[_stateMachine, KPLIB_fnc_fob_scanSite, {
    [_this] call KPLIB_fnc_fob_enterState;
    [_this] call KPLIB_fnc_core_claimAttackSlot;
}, {}, "contested"] call CBA_statemachine_fnc_addState;

[_stateMachine, KPLIB_fnc_fob_scanSite, {
    [_this] call KPLIB_fnc_fob_enterState;
    _this setVariable ["KPLIB_fob_defenders", [SITE_POSITION(_this), KPLIB_b_squadInf] call KPLIB_fnc_core_spawnDefenders];
}, {}, "defending"] call CBA_statemachine_fnc_addState;

[_stateMachine, KPLIB_fnc_fob_scanSite, {
    [_this] call KPLIB_fnc_fob_enterState;
    [_this, true] call KPLIB_fnc_fob_setAttacked;
}, {
    [_this, false] call KPLIB_fnc_fob_setAttacked;
    [_this, DEFENDER_CLEANUP_DELAY] call KPLIB_fnc_core_releaseAttackSlot;
    [KPLIB_fnc_core_removeDefenders, [SITE_DEFENDERS(_this)], DEFENDER_CLEANUP_DELAY] call CBA_fnc_waitAndExecute;
}, "vulnerable"] call CBA_statemachine_fnc_addState;

[_stateMachine, {}, KPLIB_fnc_fob_lose, {}, "lost"] call CBA_statemachine_fnc_addState;

[_stateMachine, {}, {
    private _position = SITE_POSITION(_this);

    ["KPLIB_fob_event_defended", [_position, [_position] call KPLIB_fnc_fob_getName]] call CBA_fnc_globalEvent;
}, {}, "defended"] call CBA_statemachine_fnc_addState;

[_stateMachine, "held", "contested", {
    KPLIB_endgame isEqualTo 0
    && {SITE_OWNER(_this) isEqualTo KPLIB_side_enemy}
    && {[] call KPLIB_fnc_core_isAttackSlotFree}
}, {}, "enemyPresent"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "contested", "held", {
    SITE_ELAPSED(_this) >= ATTACK_CONFIRM_DELAY && {SITE_OWNER(_this) isNotEqualTo KPLIB_side_enemy}
}, {
    [_this] call KPLIB_fnc_core_releaseAttackSlot;
}, "enemyLeft"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "contested", "defending", {
    SITE_ELAPSED(_this) >= ATTACK_CONFIRM_DELAY
}, {}, "attackConfirmed"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "defending", "held", {
    SITE_ELAPSED(_this) >= ATTACK_DEFEND_DELAY && {SITE_OWNER(_this) isEqualTo KPLIB_side_player}
}, {
    [_this] call KPLIB_fnc_core_releaseAttackSlot;
    [SITE_DEFENDERS(_this)] call KPLIB_fnc_core_removeDefenders;
}, "attackRepelled"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "defending", "vulnerable", {
    SITE_ELAPSED(_this) >= ATTACK_DEFEND_DELAY
}, {}, "attackPersisted"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "vulnerable", "defended", {
    SITE_OWNER(_this) in [KPLIB_side_player, KPLIB_side_civilian]
}, {}, "attackDefeated"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "vulnerable", "lost", {
    KPLIB_endgame isEqualTo 0
    && {SITE_ELAPSED(_this) >= KPLIB_vulnerability_timer}
    && {SITE_OWNER(_this) isEqualTo KPLIB_side_enemy}
}, {}, "fobOverrun"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "defended", "held", {true}, {}, "defenceSettled"] call CBA_statemachine_fnc_addTransition;

_stateMachine
