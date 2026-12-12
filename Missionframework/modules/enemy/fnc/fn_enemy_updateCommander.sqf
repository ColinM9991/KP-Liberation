/*
    File: fn_enemy_updateCommander.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Planning step of the enemy commander, run once a minute on the server. Adds the income to the
        budget, then scores every operation it can afford against every target the operation offers and
        plans the best one. The work is a few dozen scores over sectors and FOBs, nothing is spawned here.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


if (KPLIB_endgame isNotEqualTo 0) exitWith {};

private _budget = [[] call KPLIB_fnc_enemy_getIncome] call KPLIB_fnc_enemy_addBudget;

if (GVAR(pendingOperations) >= COMMANDER_MAX_PENDING) exitWith {};

private _bestScore = 0;
private _bestType = "";
private _bestTarget = [];

{
    private _type = _x;

    if ((_y get "cost") <= _budget) then {
        {
            private _score = [_x] call (_y get "getScore");

            if (_score > _bestScore) then {
                _bestScore = _score;
                _bestType = _type;
                _bestTarget = _x;
            };
        } forEach ([] call (_y get "getTargets"));
    };
} forEach GVAR(operations);

if (_bestType isNotEqualTo "") then {
    [_bestType, _bestTarget] call KPLIB_fnc_enemy_planOperation;
};
