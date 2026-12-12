/*
    File: fn_civilian_countBuildings.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Counts the civilian buildings of a sector that are still intact.

    Parameter(s):
        _sector - Sector marker [STRING, defaults to ""]

    Returns:
        Number of buildings [NUMBER]
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]]
];

private _ignored = GVAR(ignoredBuildings);
private _buildings = (nearestObjects [markerPos _sector, ["House"], KPLIB_range_sectorCapture * BUILDING_COUNT_RADIUS_FACTOR]) select {
    !((typeOf _x) in _ignored)
};

if (KPLIB_param_buildingDamaged) exitWith {
    {damage _x == 0} count _buildings
};

{alive _x} count _buildings
