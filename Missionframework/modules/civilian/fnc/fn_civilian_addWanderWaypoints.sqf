/*
    File: fn_civilian_addWanderWaypoints.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Lets a civilian group stroll in a circle around the place it stands.

    Parameter(s):
        _group - Civilian group [GROUP, defaults to grpNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_group", grpNull, [grpNull]]
];

private _home = getPosATL (leader _group);

[_group] call KPLIB_fnc_core_resetWaypoints;

{
    [_group, _home getPos [random WANDER_RADIUS, random 360], 10, [_x], ["LIMITED", "SAFE", "BLUE", 5]] call KPLIB_fnc_core_addWaypoints;
} forEach ["MOVE", "MOVE", "MOVE", "MOVE", "CYCLE"];
