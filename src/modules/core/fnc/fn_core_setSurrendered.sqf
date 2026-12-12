/*
    File: fn_core_setSurrendered.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Makes a unit put its hands up as a captive, or lets it take them down again.

    Parameter(s):
        _unit - Unit that surrenders [OBJECT, defaults to objNull]
        _surrender - Put the hands up [BOOL, defaults to true]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_unit", objNull, [objNull]],
    ["_surrender", true, [false]]
];

if (!alive _unit) exitWith {};

if (KPLIB_ace) exitWith {
    ["ace_captives_setSurrendered", [_unit, _surrender], _unit] call CBA_fnc_targetEvent;
};

if (!_surrender) exitWith {
    _unit enableAI "ANIM";
    _unit enableAI "MOVE";
};

_unit disableAI "ANIM";
_unit disableAI "MOVE";
_unit playMove CAPTIVE_SURRENDER_ANIMATION;

[{
    _this setCaptive true;
}, _unit, CAPTIVE_ANIMATION_DELAY] call CBA_fnc_waitAndExecute;
