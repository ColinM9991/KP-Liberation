/*
    File: fn_civilian_createWoundedMachine.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the state machine over the wounded civilians. A civilian waits for treatment, is
        healed by a player and is removed some time after the players have left the town.

    Parameter(s):
        None

    Returns:
        State machine [LOCATION]
*/

#include "..\defines.hpp"

private _stateMachine = [{
    if !([KPLIB_civilianLogic, "woundedTick", WOUNDED_INTERVAL] call KPLIB_fnc_core_isTickDue) exitWith {[]};

    private _wounded = GVAR(wounded) select {!isNull _x};
    SVAR(wounded, _wounded);

    +_wounded
}] call CBA_statemachine_fnc_create;

private _playersLeft = {
    ([markerPos (_this getVariable "KPLIB_civilian_woundedSector"), WOUNDED_PLAYER_RANGE, KPLIB_side_player] call KPLIB_fnc_core_getUnitsCount) == 0
};

[_stateMachine, {}, {}, {}, "wounded"] call CBA_statemachine_fnc_addState;
[_stateMachine, {}, {}, {}, "healed"] call CBA_statemachine_fnc_addState;
[_stateMachine, {}, {
    SVAR(wounded, GVAR(wounded) - [_this]);

    [{
        deleteMarker (_this getVariable ["KPLIB_civilian_woundedMarker", ""]);
        deleteVehicle _this;
    }, _this, WOUNDED_CLEANUP_DELAY] call CBA_fnc_waitAndExecute;
}, {}, "abandoned"] call CBA_statemachine_fnc_addState;

[_stateMachine, "wounded", "healed", {
    damage _this < WOUNDED_DAMAGE
}, {
    [_this] call KPLIB_fnc_civilian_healWounded;
}, "treated"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "wounded", "abandoned", _playersLeft, {}, "leftWounded"] call CBA_statemachine_fnc_addTransition;
[_stateMachine, "healed", "abandoned", _playersLeft, {}, "leftHealed"] call CBA_statemachine_fnc_addTransition;

_stateMachine
