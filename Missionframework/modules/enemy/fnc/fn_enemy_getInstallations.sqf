/*
    File: fn_enemy_getInstallations.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Lists the installations the enemy has standing.

    Parameter(s):
        None

    Returns:
        Installations as [kind, sector, position, known to the players, profile] [ARRAY of ARRAYs]
*/

#include "..\defines.hpp"

([INSTALLATION_PROFILE_TYPE] call KPLIB_fnc_profile_getProfiles) apply {
    private _data = [_x, "data", createHashMap] call KPLIB_fnc_profile_get;

    [
        _data getOrDefault ["kind", ""],
        _data getOrDefault ["sector", ""],
        [_x, "position", [0, 0, 0]] call KPLIB_fnc_profile_get,
        _data getOrDefault ["isRevealed", false],
        _x
    ]
}
