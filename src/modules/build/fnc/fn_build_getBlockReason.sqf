/*
    File: fn_build_getBlockReason.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the reason a build menu row is unavailable to the local player.

    Parameter(s):
        _className - Class name or squad [STRING or ARRAY, defaults to ""]
        _supplyCost - Supply cost [NUMBER, defaults to 0]
        _ammoCost - Ammo cost [NUMBER, defaults to 0]
        _fuelCost - Fuel cost [NUMBER, defaults to 0]
        _cartTotals - Current totals or an empty array for the menu cart [ARRAY, defaults to []]

    Returns:
        Stringtable key or an empty string when allowed [STRING]
*/

#include "..\defines.hpp"

params [
    ["_className", "", ["", []]],
    ["_supplyCost", 0, [0]],
    ["_ammoCost", 0, [0]],
    ["_fuelCost", 0, [0]],
    ["_cartTotals", [], [[]]]
];

if (_cartTotals isEqualTo []) then {
    _cartTotals = [] call KPLIB_fnc_build_getCartTotals;
};

private _price = [_supplyCost, _ammoCost, _fuelCost];

[_className, _price, _cartTotals, GVAR(buildPosition), count units group player] call KPLIB_fnc_build_checkCartItem
