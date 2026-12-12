/*
    File: fn_enemy_engageDefenders.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Lets a garrison group that detected an enemy search and destroy around the place it started from.

    Parameter(s):
        _group - Garrison group [GROUP, defaults to grpNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_group", grpNull, [grpNull]]
];

if (((units _group) findIf {alive _x}) == -1) exitWith {};

private _home = _group getVariable ["KPLIB_enemy_defenceHome", getPosATL (leader _group)];
private _speed = ["LIMITED", "NORMAL"] select (isNull (objectParent (leader _group)));

[_group] call KPLIB_fnc_core_resetWaypoints;

{
    [
        _group,
        _home getPos [random DEFENCE_WAYPOINT_RADIUS, random 360],
        DEFENCE_WAYPOINT_PLACEMENT,
        [_x],
        [[], [_speed, "COMBAT", "YELLOW"]] select (_forEachIndex == 0)
    ] call KPLIB_fnc_core_addWaypoints;
} forEach ["SAD", "SAD", "SAD", "SAD", "CYCLE"];

_group setCurrentWaypoint [_group, 0];
