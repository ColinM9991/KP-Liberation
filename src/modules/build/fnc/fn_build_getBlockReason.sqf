/*
    File: fn_build_getBlockReason.sqf
    Author: ColinM https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns why an item cannot be built right now, or an empty string when it can.

    Parameter(s):
        _className - Class name or squad [STRING|ARRAY, defaults to ""]
        _supplyCost - Supply cost [NUMBER, defaults to 0]
        _ammoCost - Ammo cost [NUMBER, defaults to 0]
        _fuelCost - Fuel cost [NUMBER, defaults to 0]
        _cartTotals - Cart totals, read from the cart when empty [ARRAY, defaults to []]

    Returns:
        Stringtable key or empty string [STRING]
*/

#include "..\defines.hpp"

params[
	["_className", "", [[], ""]],
	["_supplyCost", 0, [0]],
	["_ammoCost", 0, [0]],
	["_fuelCost", 0, [0]],
	["_cartTotals", [], [[]]]
];

if (_cartTotals isEqualTo []) then {
	_cartTotals = [] call KPLIB_fnc_build_getCartTotals;
};

_cartTotals params ["_cartSupplies", "_cartAmmo", "_cartFuel", "_cartUnits", "_cartGroupUnits", "_cartHelis", "_cartPlanes"];

private _isSquad = _className isEqualType [];
private _isUnit = _isSquad || {_className isKindOf "Man"};

switch (true) do {
	case (([_className] call KPLIB_fnc_build_isSectorLocked) select 1): {"STR_VEHICLE_LOCKED"};
	case (!([GVAR(buildPosition), _supplyCost + _cartSupplies, _ammoCost + _cartAmmo, _fuelCost + _cartFuel] call KPLIB_fnc_build_canAffordBuildItem)): {"STR_BUILD_BLOCKED_RESOURCES"};
	case (_isUnit && {(([] call KPLIB_fnc_resources_getUnitCount) + _cartUnits) >= ([] call KPLIB_fnc_resources_getUnitCap)}): {"STR_BUILD_BLOCKED_UNITCAP"};
	case (_isUnit && {!_isSquad} && {((count units group player) + _cartGroupUnits) >= KPLIB_param_maxSquadSize}): {"STR_BUILD_BLOCKED_SQUAD"};
	case (!_isSquad && {!([_className, _cartHelis, _cartPlanes] call KPLIB_fnc_build_isVehicleAllowed)}): {"STR_BUILD_BLOCKED_VEHICLE"};
	default {""};
}