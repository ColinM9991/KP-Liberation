/*
    File: fn_enemy_routePatrols.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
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
    [_x getVariable ["group", grpNull]] call KPLIB_fnc_enemy_routePatrol;
} forEach GVAR(patrols);
