/*
    File: fn_fob_enterState.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Marks the moment a FOB entered its current state and forces a fresh scan on the next tick.

    Parameter(s):
        _site - FOB namespace [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

params [
    ["_site", locationNull, [locationNull]]
];

_site setVariable ["KPLIB_fob_stateTime", time];
_site setVariable ["KPLIB_fob_nextScan", 0];
_site setVariable ["KPLIB_fob_owner", sideUnknown];
