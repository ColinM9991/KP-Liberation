/*
    File: fn_profile_isSpawning.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Tells whether the groups of a spawned profile are still being created.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]

    Returns:
        The profile is still spawning [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]]
];

CBA_missionTime - (_profile getVariable ["spawnedAt", 0]) < SPAWN_GRACE
|| {((_profile getVariable ["groups", []]) findIf {[_x] call KPLIB_fnc_core_isGroupSpawning}) > -1}
