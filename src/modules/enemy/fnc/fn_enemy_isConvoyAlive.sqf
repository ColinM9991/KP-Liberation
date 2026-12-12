/*
    File: fn_enemy_isConvoyAlive.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Tells whether a convoy or transfer profile still has a vehicle that can drive on.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]

    Returns:
        The convoy can still move [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]]
];

((([_profile, "data", createHashMap] call KPLIB_fnc_profile_get) getOrDefault ["objects", []]) findIf {
    alive _x && {canMove _x} && {alive (driver _x)} && {!(_x getVariable ["KPLIB_captured", false])}
}) > -1
