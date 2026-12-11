/*
    File: fn_enemy_addDefenceWaypoints.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sends a garrison group on a calm patrol around the sector, or lets a vehicle hold where it
        stands, and has it search the area as soon as it detects an enemy.

    Parameter(s):
        _group - Garrison group [GROUP, defaults to grpNull]
        _position - Centre of the sector [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_group", grpNull, [grpNull]],
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

if (isNull _group) exitWith {};

private _home = getPos (leader _group);

_group setVariable ["KPLIB_enemy_defenceHome", _home];

[_group] call KPLIB_fnc_enemy_resetWaypoints;

if (isNull (objectParent (leader _group))) then {
    private _calm = ["LIMITED", "SAFE", "YELLOW", DEFENCE_WAYPOINT_PLACEMENT];

    {
        [
            _group,
            _position getPos [random DEFENCE_WAYPOINT_RADIUS, random 360],
            DEFENCE_WAYPOINT_PLACEMENT,
            [_x],
            [[], _calm] select (_forEachIndex == 0)
        ] call KPLIB_fnc_enemy_addWaypoints;
    } forEach ["MOVE", "MOVE", "MOVE", "MOVE", "CYCLE"];
} else {
    [_group, _home, 1, ["MOVE"], ["LIMITED", "SAFE", "YELLOW", 30]] call KPLIB_fnc_enemy_addWaypoints;
};

_group setCurrentWaypoint [_group, 0];

_group addEventHandler ["EnemyDetected", {
    params ["_group"];

    _group removeEventHandler [_thisEvent, _thisEventHandler];

    [_group] call KPLIB_fnc_enemy_engageDefenders;
}];
