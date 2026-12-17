/*
    File: fn_build_addCartItem.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-16
    Last Update: 2026-12-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Calculates the totals after adding one item to a preview or server cart.

    Parameter(s):
        _totals - Current cart totals [ARRAY, defaults to [0, 0, 0, 0, 0, 0, 0]]
        _className - Class name or squad [STRING or ARRAY, defaults to ""]
        _price - Supplies, ammo and fuel [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Supplies, ammo, fuel, units, group recruits, helicopters and planes [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_totals", BUILD_EMPTY_CART_TOTALS, [[]], 7],
    ["_className", "", ["", []]],
    ["_price", [0, 0, 0], [[]], 3]
];

_totals params ["", "", "", "_units", "_groupUnits", "_helis", "_planes"];

switch (true) do {
    case (_className isEqualType []): {
        _units = _units + count _className;
    };
    case (_className isKindOf "Man"): {
        _units = _units + 1;
        _groupUnits = _groupUnits + 1;
    };
    case (_className in KPLIB_b_air_classes && {!([_className] call KPLIB_fnc_core_isClassUAV)}): {
        if (_className isKindOf "Helicopter") then {
            _helis = _helis + 1;
        };

        if (_className isKindOf "Plane") then {
            _planes = _planes + 1;
        };
    };
};

private _result = (_totals select [0, 3]) vectorAdd _price;
_result append [_units, _groupUnits, _helis, _planes];

_result
