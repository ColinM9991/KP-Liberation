/*
    File: fn_profile_isNeeded.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Tells whether a profile has a reason to be spawned: a player in range, or its type wants it in the world.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]
        _range - Distance to the players in metres [NUMBER, defaults to 0]

    Returns:
        The profile should be spawned [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]],
    ["_range", 0, [0]]
];

[_profile, _range] call KPLIB_fnc_profile_isPlayerNear
|| {[_profile] call ((GVAR(types) get (_profile getVariable ["type", ""])) getOrDefault ["isActive", {false}])}
