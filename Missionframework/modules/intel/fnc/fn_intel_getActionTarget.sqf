/*
    File: fn_intel_getActionTarget.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Finds what the capture or the pick up action of the player would act on: the nearest
        surrendered unit or intel document within reach. The answer is kept for a moment, because
        action conditions ask every frame.

    Parameter(s):
        _kind - "captive" or "document" [STRING, defaults to "captive"]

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

    if (_kind == "captive") then {
        _candidates = (player nearEntities ["Man", ACTION_RANGE]) select {
            alive _x
            && {captive _x}
            && {side (group _x) isNotEqualTo KPLIB_side_player}
            && {!(_x getVariable ["ACE_isUnconscious", false])}
        };
    } else {
        _candidates = nearestObjects [player, KPLIB_intelObjectClasses, ACTION_RANGE];
    };

    _target = _candidates param [0, objNull];
};

GVAR(actionTargets) set [_kind, [CBA_missionTime + ACTION_CACHE_TIME, _target]];

_target
