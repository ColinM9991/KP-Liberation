/*
    File: fn_canBuildItem.sqf
    Author: ColinM https://github.com/ColinM9991/KP-Liberation
    Date: 2022-07-28
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Can the item be built.

    Parameter(s):

    Returns:
        Boolean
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

// Is the item affordable, including everything already in the cart
private _isAffordable = [GVAR(buildPosition), _supplyCost + _cartSupplies, _ammoCost + _cartAmmo, _fuelCost + _cartFuel] call KPLIB_fnc_build_canAffordBuildItem;
// Is the unit cap exceeded
private _exceedsUnitCap = _isUnit && {(([] call KPLIB_fnc_resources_getUnitCount) + _cartUnits) >= ([] call KPLIB_fnc_resources_getUnitCap)};
// Is the player's group full
private _exceedsSquadSize = _isUnit && {!_isSquad} && {((count units group player) + _cartGroupUnits) >= KPLIB_param_maxSquadSize};
// Is the vehicle allowed to be built
private _isVehicleAllowed = _isSquad || {[_className, _cartHelis, _cartPlanes] call KPLIB_fnc_build_isVehicleAllowed};
// Is the item sector locked
([_className] call KPLIB_fnc_build_isSectorLocked) params ["", "_isSectorLocked"];

_isAffordable && {!_exceedsUnitCap} && {!_exceedsSquadSize} && {!_isSectorLocked} && {_isVehicleAllowed}