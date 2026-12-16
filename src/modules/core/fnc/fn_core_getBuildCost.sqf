/*
    File: fn_core_getBuildCost.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Looks up a preset price. Callers validating a purchase can distinguish an unknown item from a free one.

    Parameter(s):
        _class - Class name or squad [STRING or ARRAY, defaults to ""]
        _default - Cost for an unknown item [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Supplies, ammo and fuel or the supplied default [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_class", "", ["", []]],
    ["_default", [0, 0, 0], [[]]]
];

private _priceKey = {
    if (_this isEqualType []) exitWith {_this apply {toLowerANSI _x}};

    toLowerANSI _this
};

private _prices = GVAR(buildCosts);

if (isNil "_prices") then {
    _prices = createHashMap;

    {
        {
            _prices set [(_x select 0) call _priceKey, _x select [1, 3]];
        } forEach _x;
    } forEach KPLIB_buildList;

    SVAR(buildCosts, _prices);
};

_prices getOrDefault [_class call _priceKey, _default]
