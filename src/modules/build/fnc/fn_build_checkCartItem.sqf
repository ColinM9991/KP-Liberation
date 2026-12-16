/*
    File: fn_build_checkCartItem.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-16
    Last Update: 2026-12-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks a proposed item against the FOB balance, sector unlocks and remaining capacity.

    Parameter(s):
        _className - Class name or squad [STRING or ARRAY, defaults to ""]
        _price - Supplies, ammo and fuel [ARRAY, defaults to [0, 0, 0]]
        _totals - Current cart totals [ARRAY, defaults to [0, 0, 0, 0, 0, 0, 0]]
        _fob - FOB position [ARRAY, defaults to []]
        _groupSize - Number of units in the requesting group [NUMBER, defaults to 0]

    Returns:
        Stringtable key or an empty string when allowed [STRING]
*/

#include "..\defines.hpp"

params [
    ["_className", "", ["", []]],
    ["_price", [0, 0, 0], [[]], 3],
    ["_totals", BUILD_EMPTY_CART_TOTALS, [[]], 7],
    ["_fob", [], [[]]],
    ["_groupSize", 0, [0]]
];

([_className] call KPLIB_fnc_build_isSectorLocked) params ["", "_locked"];

if (_locked) exitWith {"STR_VEHICLE_LOCKED"};

private _cost = (_totals select [0, 3]) vectorAdd _price;

if !([_fob, _cost] call KPLIB_fnc_build_canAffordBuildItem) exitWith {"STR_BUILD_BLOCKED_RESOURCES"};

_totals params ["", "", "", "_units", "_groupUnits", "_helis", "_planes"];

private _isSquad = _className isEqualType [];

if (!_isSquad && {!(_className isKindOf "Man")}) exitWith {
    if ([_className, _helis, _planes, _fob] call KPLIB_fnc_build_isVehicleAllowed) then [{""}, {"STR_BUILD_BLOCKED_VEHICLE"}]
};

private _required = if (_isSquad) then [{count _className}, {1}];
private _available = ([] call KPLIB_fnc_resources_getUnitCap) - ([] call KPLIB_fnc_resources_getUnitCount);

if (_units + _required > _available) exitWith {"STR_BUILD_BLOCKED_UNITCAP"};
if (!_isSquad && {_groupSize + _groupUnits >= KPLIB_param_maxSquadSize}) exitWith {"STR_BUILD_BLOCKED_SQUAD"};

""
