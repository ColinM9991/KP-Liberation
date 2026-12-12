/*
    File: fn_enemy_addBudget.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds strength points to the budget of the enemy commander, or takes them away. The budget stays
        between zero and its cap.

    Parameter(s):
        _amount - Strength points to add [NUMBER, defaults to 0]

    Returns:
        New budget [NUMBER]
*/

#include "..\defines.hpp"


params [
    ["_amount", 0, [0]]
];

private _budget = ((GVAR(budget) + _amount) max 0) min COMMANDER_MAX_BUDGET;

SVAR(budget, _budget);

_budget
