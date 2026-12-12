/*
    File: fn_campaign_scanHeldSector.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Updates who controls the capture area of a sector held by the players.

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

_sector setVariable ["KPLIB_campaign_owner", [markerPos SECTOR_MARKER(_sector)] call KPLIB_fnc_campaign_getAreaOwner];
