/*
    File: fn_enemy_planOperation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Plans an operation of the enemy commander against a target when the commander can afford it and
        the operation wants the target. The cost is taken from the budget now and the operation launches
        after its preparation time. KPLIB_enemy_event_operationPlanned tells the other modules what is coming.

    Parameter(s):
        _type - Name of the operation [STRING, defaults to ""]
        _target - What the operation is run against, as its definition expects it [ANY, defaults to nil]

    Returns:
        The operation was planned [BOOL]
*/

#include "..\defines.hpp"


params [
    ["_type", "", [""]],
    "_target"
];

if (!(_type in GVAR(operations)) || {isNil "_target"}) exitWith {false};

private _definition = GVAR(operations) get _type;
private _cost = _definition get "cost";

if (
    KPLIB_endgame isNotEqualTo 0
    || {GVAR(budget) < _cost}
    || {([_target] call (_definition get "getScore")) <= 0}
) exitWith {false};

private _preparation = [] call (_definition get "getPreparation");
private _pending = GVAR(pendingOperations) + 1;

[-_cost] call KPLIB_fnc_enemy_addBudget;
SVAR(pendingOperations, _pending);

["KPLIB_enemy_event_operationPlanned", [_type, _target, CBA_missionTime + _preparation]] call CBA_fnc_localEvent;
[KPLIB_fnc_enemy_launchOperation, [_type, _target], _preparation] call CBA_fnc_waitAndExecute;

[format ["Commander planned %1 against %2, launch in %3 s", _type, _target, round _preparation], "ENEMY"] call KPLIB_fnc_core_log;

true
