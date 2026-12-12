/*
    File: fn_civilian_startInformant.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the state machine of the civilian informant. While the civilians like the players,
        an informant shows up in one of their towns from time to time. He hides there for a while,
        and players who capture him and bring him to a FOB get intel and sometimes a target.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _informant = [] call CBA_fnc_createNamespace;

_informant setVariable ["unit", objNull];

SVAR(informant, _informant);

private _stateMachine = [{
    if !([KPLIB_civilianLogic, "informantTick", INFORMANT_INTERVAL] call KPLIB_fnc_core_isTickDue) exitWith {[]};

    [GVAR(informant)]
}] call CBA_statemachine_fnc_create;

private _ownsTown = {
    (([] call KPLIB_fnc_campaign_getPlayerSectors) findIf {_x in KPLIB_sectors_city || {_x in KPLIB_sectors_capital}}) > -1
};
private _lose = {
    deleteMarker INFORMANT_MARKER;
    ["KPLIB_civilian_event_notification", ["lib_civ_informant_death", []]] call CBA_fnc_globalEvent;
};

[_stateMachine, {}, {}, {}, "dormant"] call CBA_statemachine_fnc_addState;
[_stateMachine, {}, {
    _this setVariable ["dueAt", CBA_missionTime + KPLIB_civinfo_min + round (random (KPLIB_civinfo_max - KPLIB_civinfo_min))];
}, {}, "waiting"] call CBA_statemachine_fnc_addState;
[_stateMachine, {}, {
    [_this] call KPLIB_fnc_civilian_spawnInformant;
}, {}, "arriving"] call CBA_statemachine_fnc_addState;
[_stateMachine, {
    if (([_this getVariable "unit", INFORMANT_PLAYER_RANGE] call KPLIB_fnc_core_getNearbyPlayers) isEqualTo []) then {
        _this setVariable ["remaining", (_this getVariable "remaining") - INFORMANT_INTERVAL];
    };
}, {}, {}, "hiding"] call CBA_statemachine_fnc_addState;
[_stateMachine, {}, {}, {}, "escorted"] call CBA_statemachine_fnc_addState;

[_stateMachine, "dormant", "waiting", _ownsTown, {}, "townLiberated"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "waiting", "arriving", {
    CBA_missionTime >= (_this getVariable "dueAt")
    && {([] call KPLIB_fnc_civilian_getReputation) >= REPUTATION_FRIENDLY}
    && {(([] call KPLIB_fnc_campaign_getPlayerSectors) findIf {_x in KPLIB_sectors_city || {_x in KPLIB_sectors_capital}}) > -1}
}, {}, "due"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "arriving", "hiding", {
    !isNull (_this getVariable "unit")
}, {}, "arrived"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "arriving", "waiting", {true}, {}, "stayedAway"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "hiding", "waiting", {
    !alive (_this getVariable "unit")
}, _lose, "killedHiding"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "hiding", "escorted", {
    side (group (_this getVariable "unit")) isNotEqualTo KPLIB_side_civilian
}, {
    private _unit = _this getVariable "unit";

    [_unit, false] call KPLIB_fnc_civilian_surrenderInformant;
    ["KPLIB_civilian_event_informantCaptured", [_unit]] call CBA_fnc_globalEvent;
}, "captured"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "hiding", "waiting", {
    (_this getVariable "remaining") <= 0
}, {
    deleteVehicle (_this getVariable "unit");
    deleteMarker INFORMANT_MARKER;
    ["KPLIB_civilian_event_notification", ["lib_civ_informant_fail", []]] call CBA_fnc_globalEvent;
}, "left"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "escorted", "waiting", {
    !alive (_this getVariable "unit")
}, _lose, "killedEscorted"] call CBA_statemachine_fnc_addTransition;

[_stateMachine, "escorted", "waiting", {
    private _unit = _this getVariable "unit";
    private _fob = [getPos _unit] call KPLIB_fnc_fob_getNearest;

    isNull (objectParent _unit) && {_fob isNotEqualTo []} && {_unit distance _fob < INFORMANT_FOB_RANGE}
}, {
    [_this getVariable "unit"] call KPLIB_fnc_civilian_deliverInformant;
}, "delivered"] call CBA_statemachine_fnc_addTransition;

SVAR(informantMachine, _stateMachine);
