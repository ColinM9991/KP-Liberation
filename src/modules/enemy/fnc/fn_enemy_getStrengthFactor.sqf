/*
    File: fn_enemy_getStrengthFactor.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns the factor the enemy scales its numbers with when adaptive enemies are on: lower with
        few players and player side units around.

    Parameter(s):
        None

    Returns:
        Factor between 0.5 and 1 [NUMBER]
*/

if (!KPLIB_param_adaptive) exitWith {1};

private _opposition = 0.2 * (KPLIB_side_player countSide allUnits) + ([] call KPLIB_fnc_core_getPlayerCount);

(0.5 + _opposition / 25) min 1
