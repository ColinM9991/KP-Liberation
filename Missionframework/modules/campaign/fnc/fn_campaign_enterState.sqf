/*
    File: fn_campaign_enterState.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Marks the moment a sector entered its current state and forces a fresh scan on the next tick.

    Parameter(s):
        _sector - Sector namespace [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

params [
    ["_sector", locationNull, [locationNull]]
];

_sector setVariable ["KPLIB_campaign_stateTime", time];
_sector setVariable ["KPLIB_campaign_nextScan", 0];
_sector setVariable ["KPLIB_campaign_owner", sideUnknown];
