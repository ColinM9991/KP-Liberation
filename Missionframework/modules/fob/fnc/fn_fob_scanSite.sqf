/*
    File: fn_fob_scanSite.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Updates who controls the area of a FOB.

    Parameter(s):
        _site - FOB namespace [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_site", locationNull, [locationNull]]
];

if (time < (_site getVariable ["KPLIB_fob_nextScan", 0])) exitWith {};

_site setVariable ["KPLIB_fob_nextScan", time + SITE_SCAN_INTERVAL];
_site setVariable ["KPLIB_fob_owner", [SITE_POSITION(_site)] call KPLIB_fnc_campaign_getAreaOwner];
