/*
    File: fn_intel_getRoute.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Picks two enemy sectors far enough apart for an enemy courier or convoy to drive between.

    Parameter(s):
        None

    Returns:
        Origin and destination sector, empty when there are none [ARRAY of STRINGs]
*/

#include "..\defines.hpp"

private _sectors = ([] call KPLIB_fnc_campaign_getEnemySectors) - ([] call KPLIB_fnc_campaign_getActiveSectors);
private _pairs = [];

{
    private _origin = _x;

    {
        if ((markerPos _origin) distance2D (markerPos _x) >= ROUTE_MIN_DISTANCE) then {
            _pairs pushBack [_origin, _x];
        };
    } forEach (_sectors - [_origin]);
} forEach _sectors;

if (_pairs isEqualTo []) exitWith {[]};

selectRandom _pairs
