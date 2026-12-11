/*
    File: fn_resources_produce.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Counts down the production timer of a site. When it runs out the timer restarts and a crate of the selected resource is added to the storage,
        unless nothing is selected or the storage is full.

    Parameter(s):
        _site    - Production site entry, which is modified [ARRAY, defaults to []]
        _storage - Sector storage of the site [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_site", [], [[]]],
    ["_storage", objNull, [objNull]]
];

private _timer = (_site select PRODUCTION_TIMER) - 1;

if (_timer >= 1) exitWith {
    _site set [PRODUCTION_TIMER, _timer];
};

_site set [PRODUCTION_TIMER, KPLIB_production_interval];

private _resource = _site select PRODUCTION_RESOURCE;

if !(_resource in [0, 1, 2]) exitWith {};
if (count attachedObjects _storage >= PRODUCTION_STORAGE_CAPACITY) exitWith {};

private _statName = ["stats_supplies_produced", "stats_ammo_produced", "stats_fuel_produced"] select _resource;
missionNamespace setVariable [_statName, (missionNamespace getVariable [_statName, 0]) + PRODUCTION_CRATE_VALUE];

private _crateClass = [KPLIB_b_crateSupply, KPLIB_b_crateAmmo, KPLIB_b_crateFuel] select _resource;
private _crate = [_crateClass, PRODUCTION_CRATE_VALUE, getPosATL _storage] call KPLIB_fnc_createCrate;
[_crate, _storage] call KPLIB_fnc_crateToStorage;
