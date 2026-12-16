/*
    File: fn_build_canAffordBuildItem.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2022-07-28
    Last Update: 2026-12-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks the cart cost against the published FOB balance before payment.

    Parameter(s):
        _fob - FOB position [ARRAY, defaults to []]
        _cost - Supplies, ammo and fuel [ARRAY, defaults to [0, 0, 0]]

    Returns:
        True if the balance covers the cost [BOOL]
*/

params [
    ["_fob", [], [[]]],
    ["_cost", [0, 0, 0], [[]], 3]
];

([_fob] call KPLIB_fnc_resources_getFobResources) params ["", "_supplies", "_ammo", "_fuel"];

((_cost vectorDiff [_supplies, _ammo, _fuel]) findIf {_x > 0}) isEqualTo -1
