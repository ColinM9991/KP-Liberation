/*
    File: fn_campaign_setSectorActive.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds a sector to or removes it from the replicated list of active sectors.

    Parameter(s):
        _sector - Sector namespace [LOCATION, defaults to locationNull]
        _active - True to mark the sector as active [BOOL, defaults to true]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", locationNull, [locationNull]],
    ["_active", true, [true]]
];

private _marker = SECTOR_MARKER(_sector);
private _activeSectors = PGVAR(activeSectors, []) - [_marker];

if (_active) then {
    _activeSectors pushBack _marker;
} else {
    [_sector] call KPLIB_fnc_campaign_removeObjectives;
};

PSVAR(activeSectors, _activeSectors);

[format ["Sector %1 (%2) %3", markerText _marker, _marker, ["deactivated", "activated"] select _active], "SECTORSPAWN"] call KPLIB_fnc_core_log;
