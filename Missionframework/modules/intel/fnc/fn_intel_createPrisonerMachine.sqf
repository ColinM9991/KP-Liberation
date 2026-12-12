/*
    File: fn_intel_createPrisonerMachine.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the state machine over the surrendered soldiers. A soldier waits to be captured,
        follows his captor and is interrogated at a FOB. Left alone on the way he runs back to
        his own side.

    Parameter(s):
        None

    Returns:
        State machine [LOCATION]
*/

#include "..\defines.hpp"

private _stateMachine = [{
    if !([KPLIB_intelLogic, "prisonerTick", PRISONER_INTERVAL] call KPLIB_fnc_core_isTickDue) exitWith {[]};

    private _prisoners = GVAR(prisoners) select {!isNull _x};
    SVAR(prisoners, _prisoners);

    +_prisoners
}] call CBA_statemachine_fnc_create;

private _isDead = {
    !alive _this
};

[_stateMachine, {}, {}, {}, "surrendered"] call CBA_statemachine_fnc_addState;
[_stateMachine, {}, {}, {}, "captured"] call CBA_statemachine_fnc_addState;
[_stateMachine, {}, {
    SVAR(prisoners, GVAR(prisoners) - [_this]);
}, {}, "released"] call CBA_statemachine_fnc_addState;

[_stateMachine, "surrendered", "released", _isDead, {}, "diedWaiting"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "surrendered", "captured", {
    side (group _this) isEqualTo KPLIB_side_player
}, {
    [_this, false] call KPLIB_fnc_core_setSurrendered;

    if (!KPLIB_ace) then {
        _this setCaptive false;
    };

    ["KPLIB_core_event_captiveReleased", [_this]] call CBA_fnc_globalEvent;
}, "taken"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "captured", "released", {
    !alive _this || {typeOf _this == KPLIB_b_heliPilotUnit}
}, {}, "notInterrogated"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "captured", "released", {
    private _fob = [getPos _this] call KPLIB_fnc_fob_getNearest;

    isNull (objectParent _this) && {_fob isNotEqualTo []} && {_this distance _fob < PRISONER_FOB_RANGE}
}, {
    ["KPLIB_core_event_captiveSeated", [_this, KPLIB_side_civilian]] call CBA_fnc_globalEvent;

    [KPLIB_fnc_intel_rewardPrisoner, [_this], PRISONER_SETTLE_DELAY] call CBA_fnc_waitAndExecute;
}, "delivered"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "captured", "released", {
    private _prisoner = _this;

    ((allUnits inAreaArray [_prisoner, PRISONER_GUARD_RANGE, PRISONER_GUARD_RANGE]) findIf {
        _x distance _prisoner < PRISONER_GUARD_RANGE
        && {_x isNotEqualTo _prisoner}
        && {!((toLower (typeOf _x)) in KPLIB_o_inf_classes)}
        && {!((typeOf _x) in KPLIB_o_militiaInfantry)}
    }) == -1
}, {
    ["KPLIB_intel_event_prisonerEscaped", [_this]] call CBA_fnc_globalEvent;
}, "leftAlone"] call CBA_statemachine_fnc_addTransition;

_stateMachine
