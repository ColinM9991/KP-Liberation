/*
    File: fn_build_getCartTotals.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Totals the cost and capacity used by the items in the build menu.

    Parameter(s):
        None

    Returns:
        Supplies, ammo, fuel, units, group recruits, helicopters and planes [ARRAY]
*/

#include "..\defines.hpp"

private _totals = BUILD_EMPTY_CART_TOTALS;

{
    private _className = _x getVariable ["KPLIB_build_className", typeOf _x];
    private _price = _x getVariable ["KPLIB_buildPrice", [0, 0, 0]];

    _totals = [_totals, _className, _price] call KPLIB_fnc_build_addCartItem;
} forEach GVAR(buildCart);

_totals
