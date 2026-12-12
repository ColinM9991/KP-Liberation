/*
    File: fn_core_releaseCaptive.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_core_event_captiveReleased handler on every machine. The machine a captured unit
        becomes local to lets it stand up, so it can follow its captor.

    Parameter(s):
        _unit - Captured unit [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_unit", objNull, [objNull]]
];

[{
    params ["_unit"];

    local _unit || {!alive _unit}
}, {
    params ["_unit"];

    if (!alive _unit) exitWith {};

    _unit playMove CAPTIVE_STAND_ANIMATION;

    [{
        _this enableAI "ANIM";
        _this enableAI "MOVE";
    }, _unit, CAPTIVE_ANIMATION_DELAY] call CBA_fnc_waitAndExecute;

    [{
        ["KPLIB_core_event_animationRequested", [_this, ""]] call CBA_fnc_globalEvent;
    }, _unit, 2 * CAPTIVE_ANIMATION_DELAY] call CBA_fnc_waitAndExecute;
}, [_unit], CAPTIVE_LOCALITY_TIMEOUT] call CBA_fnc_waitUntilAndExecute;
