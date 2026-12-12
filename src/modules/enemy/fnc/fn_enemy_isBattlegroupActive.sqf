/*
    File: fn_enemy_isBattlegroupActive.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Tells whether a battlegroup is close enough to its target to fight there without players around.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]

    Returns:
        The battlegroup is at its target [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]]
];

private _destination = ([_profile, "data", createHashMap] call KPLIB_fnc_profile_get) getOrDefault ["destination", [0, 0, 0]];

([_profile, "position", [0, 0, 0]] call KPLIB_fnc_profile_get) distance2D _destination < BATTLEGROUP_ACTIVE_RANGE
