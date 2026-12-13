/*
    File: fn_core_showAttackMarkers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shows a set of attack markers and keeps their countdowns running while any attack is listed.

    Parameter(s):
        _prefix - Marker name prefix of the set [STRING, defaults to ""]
        _attacks - Attacks as [position, end time] pairs [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_prefix", "", [""]],
    ["_attacks", [], [[]]]
];

GVAR(shownAttacks) set [_prefix, _attacks];
[_prefix, _attacks] call KPLIB_fnc_core_updateAttackMarkers;

private _timers = GVAR(attackTimers);

if (_attacks isEqualTo [] || {_prefix in _timers}) exitWith {};

private _handle = [{
    params ["_prefix", "_handle"];

    private _attacks = GVAR(shownAttacks) getOrDefault [_prefix, []];

    if (_attacks isEqualTo []) exitWith {
        [_handle] call CBA_fnc_removePerFrameHandler;
        GVAR(attackTimers) deleteAt _prefix;
    };

    [_prefix, _attacks] call KPLIB_fnc_core_updateAttackMarkers;
}, ATTACK_TIMER_INTERVAL, _prefix] call CBA_fnc_addPerFrameHandler;

_timers set [_prefix, _handle];
