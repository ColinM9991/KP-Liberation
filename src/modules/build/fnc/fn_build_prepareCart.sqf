/*
    File: fn_build_prepareCart.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-16
    Last Update: 2026-12-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Prices valid placements in order and allocates empty groups so unavailable squads are excluded before payment.

    Parameter(s):
        _items - Requested placements [ARRAY, defaults to []]
        _fob - FOB position [ARRAY, defaults to []]
        _groupSize - Current size of the requesting group [NUMBER, defaults to 0]

    Returns:
        Accepted placements with squad groups and total cost [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_items", [], [[]]],
    ["_fob", [], [[]]],
    ["_groupSize", 0, [0]]
];

private _accepted = [];
private _totals = BUILD_EMPTY_CART_TOTALS;

{
    if !(_x isEqualType []) then {
        continue;
    };

    _x params [
        ["_className", "", ["", []]],
        ["_position", [], [[]], 3],
        ["_orientation", [], [[]], 2]
    ];

    if (_position isEqualTo [] || {_orientation isEqualTo []} || {_className isEqualTo []}) then {
        continue;
    };

    if (_className isEqualType [] && {!(_className isEqualTypeAll "")}) then {
        continue;
    };

    if !([_position, _fob, KPLIB_range_fob] call KPLIB_fnc_build_isPositionInArea) then {
        continue;
    };

    private _price = [_className, []] call KPLIB_fnc_core_getBuildCost;

    if (_price isEqualTo []) then {
        continue;
    };

    private _reason = [_className, _price, _totals, _fob, _groupSize] call KPLIB_fnc_build_checkCartItem;

    if (_reason isNotEqualTo "") then {
        continue;
    };

    private _group = grpNull;

    if (_className isEqualType []) then {
        _group = createGroup [KPLIB_side_player, true];

        if (isNull _group) then {
            continue;
        };
    };

    _accepted pushBack [_className, _position, _orientation, _group];
    _totals = [_totals, _className, _price] call KPLIB_fnc_build_addCartItem;
} forEach _items;

[_accepted, _totals select [0, 3]]
