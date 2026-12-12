/*
    File: fn_campaign_scanEnemySector.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Counts the player side units inside the activation range of an enemy sector.
        The range shrinks as the enemy side gets closer to its unit cap.

    Parameter(s):
        _sector - Sector namespace [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", locationNull, [locationNull]]
];

if !(SECTOR_SCAN_DUE(_sector)) exitWith {};

SECTOR_SCHEDULE_SCAN(_sector);

private _range = [[] call KPLIB_fnc_core_getEnemyCount] call KPLIB_fnc_campaign_getActivationRange;
private _bluforNear = [markerPos SECTOR_MARKER(_sector), _range, KPLIB_side_player] call KPLIB_fnc_core_getUnitsCount;

_sector setVariable ["KPLIB_campaign_bluforNear", _bluforNear];
