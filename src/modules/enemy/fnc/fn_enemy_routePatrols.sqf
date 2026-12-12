/*
    File: fn_enemy_routePatrols.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gives every patrol that is out a new job, after the reinforcement target changed.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

{
    private _profile = _x getVariable ["profile", locationNull];

    if ([_profile] call KPLIB_fnc_profile_exists) then {
        [_profile, [_profile] call KPLIB_fnc_enemy_planPatrolJob] call KPLIB_fnc_enemy_assignPatrolJob;
    };
} forEach GVAR(patrols);
