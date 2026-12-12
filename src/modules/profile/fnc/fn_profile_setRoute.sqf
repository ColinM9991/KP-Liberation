/*
    File: fn_profile_setRoute.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gives a virtual profile a new looping route and, when given, a new speed. A spawned group keeps its waypoints.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]
        _route - Positions the group travels in a loop [ARRAY of ARRAYs, defaults to []]
        _speed - Travel speed in metres per second, negative to keep the current one [NUMBER, defaults to -1]

    Returns:
        Nothing
*/

params [
    ["_profile", locationNull, [locationNull]],
    ["_route", [], [[]]],
    ["_speed", -1, [0]]
];

if !([_profile] call KPLIB_fnc_profile_exists) exitWith {};

_profile setVariable ["route", _route];
_profile setVariable ["routeIndex", 0];

if (_speed >= 0) then {
    _profile setVariable ["speed", _speed];
};
