/*
    File: fn_enemy_launchOperation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Launches a planned operation of the enemy commander. An operation that can not start any more
        gives its cost back. KPLIB_enemy_event_operationLaunched and KPLIB_enemy_event_operationCancelled
        tell the other modules how it went.

    Parameter(s):
        _type - Name of the operation [STRING, defaults to ""]
        _target - What the operation is run against [ANY, defaults to nil]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_type", "", [""]],
    "_target"
];

private _pending = (GVAR(pendingOperations) - 1) max 0;

SVAR(pendingOperations, _pending);

if (!(_type in GVAR(operations)) || {isNil "_target"}) exitWith {};

private _definition = GVAR(operations) get _type;

if (KPLIB_endgame isEqualTo 0 && {[_target] call (_definition get "launch")}) exitWith {
    ["KPLIB_enemy_event_operationLaunched", [_type, _target]] call CBA_fnc_localEvent;
};

[_definition get "cost"] call KPLIB_fnc_enemy_addBudget;
["KPLIB_enemy_event_operationCancelled", [_type, _target]] call CBA_fnc_localEvent;
