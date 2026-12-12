/*
    File: fn_logistics_getDestinations.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Lists the places a convoy can drive to, which are the FOBs and the production sites, sorted by
        name.

    Parameter(s):
        None

    Returns:
        Entries of [name, position, supplies, ammo, fuel] [ARRAY]
*/

private _destinations = [];

{
    _x params ["_position", "_supplies", "_ammo", "_fuel"];

    _destinations pushBack [format ["FOB %1", KPLIB_militaryAlphabet select _forEachIndex], _position, _supplies, _ammo, _fuel];
} forEach ([] call KPLIB_fnc_resources_getAllFobResources);

{
    _destinations pushBack [_x select 0, markerPos (_x select 1), _x select 9, _x select 10, _x select 11];
} forEach ([] call KPLIB_fnc_resources_getProduction);

_destinations sort true;

_destinations
