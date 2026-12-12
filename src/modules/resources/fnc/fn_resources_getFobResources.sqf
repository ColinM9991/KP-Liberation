/*
    File: fn_resources_getFobResources.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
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

private _index = (["fobResources", _fobResources] call KPLIB_fnc_core_indexList) getOrDefault [_fob, -1];

[_fobResources, _index, [[0, 0, 0], 0, 0, 0, false, false]] call KPLIB_fnc_core_selectOrDefault
