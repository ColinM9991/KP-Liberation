/*
    File: fn_enemy_getPatrolJob.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns the job a patrol profile is on.

    Parameter(s):
        _profile - Patrol profile [LOCATION, defaults to locationNull]

    Returns:
        [kind, target position, hold until, started at, sector marker] [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]]
];

(([_profile, "data", createHashMap] call KPLIB_fnc_profile_get) getOrDefault ["job", []]) params [
    ["_kind", "patrol", [""]],
    ["_target", [0, 0, 0], [[]]],
    ["_until", -1, [0]],
    ["_startedAt", 0, [0]],
    ["_marker", "", [""]]
];

[_kind, _target, _until, _startedAt, _marker]
