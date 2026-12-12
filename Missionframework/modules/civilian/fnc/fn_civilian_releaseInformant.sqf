/*
    File: fn_civilian_releaseInformant.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_civilian_event_informantCaptured handler on every machine. The machine the captured
        informant becomes local to lets him stand up, so he can follow his captor.

    Parameter(s):
        _unit - Informant [OBJECT, defaults to objNull]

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

    _unit playMove INFORMANT_STAND_ANIMATION;

    [{
        _this enableAI "ANIM";
        _this enableAI "MOVE";
    }, _unit, 2] call CBA_fnc_waitAndExecute;

    [{
        ["KPLIB_core_event_animationRequested", [_this, ""]] call CBA_fnc_globalEvent;
    }, _unit, 4] call CBA_fnc_waitAndExecute;
}, [_unit], INFORMANT_LOCALITY_TIMEOUT] call CBA_fnc_waitUntilAndExecute;
