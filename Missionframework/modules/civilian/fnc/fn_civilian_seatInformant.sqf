/*
    File: fn_civilian_seatInformant.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_civilian_event_informantArrived handler on every machine. The machine the informant is
        local to takes him out of the group of his captor and sits him down.

    Parameter(s):
        _unit - Informant [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_unit", objNull, [objNull]]
];

if (!local _unit) exitWith {};

[{
    if (!alive _this) exitWith {};

    [_this] joinSilent (createGroup [KPLIB_side_player, true]);

    _this playMove INFORMANT_SIT_ANIMATION;
    _this disableAI "ANIM";
    _this disableAI "MOVE";

    [{
        ["KPLIB_core_event_animationRequested", [_this, INFORMANT_SITTING_ANIMATION]] call CBA_fnc_globalEvent;
    }, _this, 5] call CBA_fnc_waitAndExecute;
}, _unit, 5] call CBA_fnc_waitAndExecute;
