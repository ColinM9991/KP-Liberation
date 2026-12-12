/*
    File: fn_resources_addProductionSite.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds a captured factory to the production sites on the server, with the facilities assigned to it and nothing selected for production.

    Parameter(s):
        _sector - Sector marker [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]]
];

if (([_sector] call KPLIB_fnc_campaign_getSectorType) isNotEqualTo "factory") exitWith {};

private _markers = PGVAR(productionMarkers, []);
([_markers, (["productionMarkers", _markers] call KPLIB_fnc_core_indexList) getOrDefault [_sector, -1], []] call KPLIB_fnc_core_selectOrDefault) params ["", ["_supplies", false], ["_ammo", false], ["_fuel", false]];

private _production = PGVAR(production, []) select {(_x select PRODUCTION_SECTOR) != _sector};
_production pushBack [markerText _sector, _sector, 1, [], _supplies, _ammo, _fuel, PRODUCTION_RESOURCE_NONE, KPLIB_production_interval, 0, 0, 0];

[_production] call KPLIB_fnc_resources_setProduction;
