/*
    File: fn_intel_getActionTarget.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Finds the surrendered unit, intel document or checkpoint car the actions of the player would act on.

    Parameter(s):
        _kind - "captive", "document" or "car" [STRING, defaults to "captive"]

    Returns:
        Target, objNull without one [OBJECT]
*/

#include "..\defines.hpp"

params [
    ["_kind", "captive", [""]]
];

(GVAR(actionTargets) getOrDefault [_kind, [NEVER, objNull]]) params ["_validUntil", "_cached"];

if (CBA_missionTime < _validUntil) exitWith {_cached};

private _target = objNull;

if (alive player && {isNull (objectParent player)} && {[PERMISSION_MISC] call KPLIB_fnc_command_hasPermission}) then {
    private _candidates = [];

    if (_kind isEqualTo "car") then {
        _candidates = (player nearEntities ["Car", ROADBLOCK_SEARCH_RANGE]) select {_x getVariable ["KPLIB_intel_roadblockWaiting", false]};
    };

    if (_kind == "captive") then {
        _candidates = (player nearEntities ["Man", ACTION_RANGE]) select {
            alive _x
            && {captive _x}
            && {side (group _x) isNotEqualTo KPLIB_side_player}
            && {!(_x getVariable ["ACE_isUnconscious", false])}
        };
    };

    if (_kind isEqualTo "document") then {
        _candidates = nearestObjects [player, KPLIB_intelObjectClasses, ACTION_RANGE];
    };

    _target = _candidates param [0, objNull];
};

GVAR(actionTargets) set [_kind, [CBA_missionTime + ACTION_CACHE_TIME, _target]];

_target
