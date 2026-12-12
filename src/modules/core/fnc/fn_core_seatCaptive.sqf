/*
    File: fn_core_seatCaptive.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_core_event_captiveSeated handler on every machine. The machine a delivered captive is
        local to takes it out of the group of its captor and sits it down.

    Parameter(s):
        _unit - Delivered captive [OBJECT, defaults to objNull]
        _side - Side of the group the captive joins [SIDE, defaults to civilian]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_unit", objNull, [objNull]],
    ["_side", civilian, [sideEmpty]]
];

if (!local _unit) exitWith {};

[{
    params ["_unit", "_side"];

    if (!alive _unit) exitWith {};

    [_unit] joinSilent (createGroup [_side, true]);

    _unit playMove CAPTIVE_SIT_ANIMATION;
    _unit disableAI "ANIM";
    _unit disableAI "MOVE";

    [{
        ["KPLIB_core_event_animationRequested", [_this, CAPTIVE_SITTING_ANIMATION]] call CBA_fnc_globalEvent;
    }, _unit, CAPTIVE_SEAT_DELAY] call CBA_fnc_waitAndExecute;
}, [_unit, _side], CAPTIVE_SEAT_DELAY] call CBA_fnc_waitAndExecute;
