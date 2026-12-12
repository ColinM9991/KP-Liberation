/*
    File: fn_fob_updateUpgrades.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Finds the upgrade buildings that stand in each FOB and publishes the upgrades each FOB has.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


if (!isServer) exitWith {};

private _classes = UPGRADE_CLASSES;
private _classNames = keys _classes;

private _upgrades = ([] call KPLIB_fnc_fob_getFobs) apply {
    private _buildings = (nearestObjects [_x, _classNames, KPLIB_range_fob]) select {alive _x};
    private _names = (_buildings apply {_classes getOrDefault [toLower (typeOf _x), ""]}) - [""];

    _names arrayIntersect _names
};

if (_upgrades isNotEqualTo PGVAR(upgrades, [])) then {
    PSVAR(upgrades, _upgrades);
};
