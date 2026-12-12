/*
    File: fn_enemy_routePatrols.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gives every patrol that is out its waypoints again, after the reinforcement target changed.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

{
    private _profile = _x getVariable ["profile", locationNull];
    private _group = [_profile, "group", grpNull] call KPLIB_fnc_profile_get;

    if (isNull _group) then {
        private _position = [_profile, "position", [0, 0, 0]] call KPLIB_fnc_profile_get;

        [_profile, [_position] call KPLIB_fnc_enemy_getPatrolRoute] call KPLIB_fnc_profile_setRoute;
    } else {
        [_group] call KPLIB_fnc_enemy_routePatrol;
    };
} forEach GVAR(patrols);
