/*
    File: fn_resources_getFobResources.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the stored resources and buildings of a FOB.

    Parameter(s):
        _fob - FOB position [ARRAY, defaults to [0, 0, 0]]

    Returns:
        [position, supplies, ammo, fuel, hasAirControl, hasLogisticStation], zero values when the FOB is unknown [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_fob", [0, 0, 0], [[]], [2, 3]]
];

private _fobResources = PGVAR(fobResources, []);

[_fobResources, _fobResources findIf {(_x select 0) isEqualTo _fob}, [[0, 0, 0], 0, 0, 0, false, false]] call KPLIB_fnc_core_selectOrDefault
