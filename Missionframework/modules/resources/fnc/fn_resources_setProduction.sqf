/*
    File: fn_resources_setProduction.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Publishes the production sites when they changed and keeps the facility list shown on the factory markers in step.
        Every change to the production sites on the server goes through this function. The given array must not be the published one.

    Parameter(s):
        _production - Production site entries [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_production", [], [[]]]
];

_production sort true;

if (PGVAR(production, []) isEqualTo _production) exitWith {};

PSVAR(production, _production);

private _markers = PGVAR(productionMarkers, []) apply {
    _x params ["_sector", "", "", "", "_name"];

    private _site = [_production, _production findIf {(_x select PRODUCTION_SECTOR) == _sector}, []] call KPLIB_fnc_core_selectOrDefault;

    if (_site isEqualTo []) then {
        _x
    } else {
        [_sector] + (_site select [PRODUCTION_FACILITIES, 3]) + [_name]
    }
};

if (PGVAR(productionMarkers, []) isEqualTo _markers) exitWith {};

PSVAR(productionMarkers, _markers);
["KPLIB_resources_event_productionChanged", []] call CBA_fnc_globalEvent;
