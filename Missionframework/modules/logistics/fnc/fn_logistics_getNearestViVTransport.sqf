/*
    File: fn_logistics_getNearestViVTransport.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Finds the closest vehicle that can take the given object as vehicle in vehicle cargo.

    Parameter(s):
        _object - Object to transport [OBJECT, defaults to objNull]
        _radius - Search radius [NUMBER, defaults to VIV_SEARCH_RADIUS]

    Returns:
        Closest transport or objNull [OBJECT]
*/

#include "..\defines.hpp"

params [
    ["_object", objNull, [objNull]],
    ["_radius", VIV_SEARCH_RADIUS, [0]]
];

private _transports = nearestObjects [_object, ["AllVehicles"], _radius];

[_transports, _transports findIf {(_x canVehicleCargo _object) select 0}, objNull] call KPLIB_fnc_core_selectOrDefault
