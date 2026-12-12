/*
    File: fn_civilian_createIedMachine.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the state machine over the IEDs of this machine. An armed IED goes off when enough
        players come close and is given up when its sector calms down.

    Parameter(s):
        None

    Returns:
        State machine [LOCATION]
*/

#include "..\defines.hpp"

private _stateMachine = [{
    if !([KPLIB_civilianLogic, "iedTick", IED_INTERVAL] call KPLIB_fnc_core_isTickDue) exitWith {[]};

    +GVAR(ieds)
}] call CBA_statemachine_fnc_create;

[_stateMachine, {}, {}, {}, "armed"] call CBA_statemachine_fnc_addState;
[_stateMachine, {}, {
    SVAR(ieds, GVAR(ieds) - [_this]);
    _this call CBA_fnc_deleteNamespace;
}, {}, "spent"] call CBA_statemachine_fnc_addState;

[_stateMachine, "armed", "spent", {
    private _mine = _this getVariable "mine";

    !mineActive _mine
    || {!([_this getVariable "sector", _this getVariable "ambush", _this getVariable "createdAt"] call KPLIB_fnc_civilian_isSectorHot)}
}, {
    [{
        deleteVehicle _this;
    }, _this getVariable "mine", [IED_SECTOR_LIFETIME, IED_AMBUSH_LIFETIME] select (_this getVariable "ambush")] call CBA_fnc_waitAndExecute;
}, "givenUp"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "armed", "spent", {
    private _position = getPosATL (_this getVariable "mine");

    ({side _x == KPLIB_side_player} count (_position nearEntities ["Man", IED_RADIUS_INFANTRY])) >= (_this getVariable "infantry")
    || {((_position nearEntities [["Car", "Tank", "Air"], IED_RADIUS_VEHICLE]) findIf {side _x == KPLIB_side_player}) > -1}
}, {
    private _mine = _this getVariable "mine";

    if (_this getVariable "strong") then {
        createVehicle [IED_STRONG_CLASS, getPosATL _mine, [], 0, "CAN_COLLIDE"];
        deleteVehicle _mine;
    } else {
        _mine setDamage 1;
    };

    ["KPLIB_civilian_event_iedDetonated", []] call CBA_fnc_serverEvent;
}, "triggered"] call CBA_statemachine_fnc_addTransition;

_stateMachine
