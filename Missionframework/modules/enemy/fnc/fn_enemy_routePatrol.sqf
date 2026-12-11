/*
    File: fn_enemy_routePatrol.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gives a patrol its waypoints: to the sector that called for reinforcements when there is
        one, otherwise a round through the enemy sectors near the patrol.

    Parameter(s):
        _group - Patrol group [GROUP, defaults to grpNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_group", grpNull, [grpNull]]
];

if (isNull _group) exitWith {};

[_group] call KPLIB_fnc_enemy_resetWaypoints;

private _target = GVAR(reinforcementTarget);

if (_target isNotEqualTo "") exitWith {
    private _position = markerPos _target;

    [_group, _position, REINFORCEMENT_WAYPOINT_PLACEMENT, ["MOVE"], ["FULL", "SAFE", "YELLOW", 30]] call KPLIB_fnc_enemy_addWaypoints;
    [_group, _position, REINFORCEMENT_WAYPOINT_PLACEMENT, ["SAD", "SAD", "CYCLE"], ["LIMITED"]] call KPLIB_fnc_enemy_addWaypoints;
};

private _origin = getPos (leader _group);
private _sectors = (KPLIB_sectors_all - ([] call KPLIB_fnc_campaign_getPlayerSectors)) select {
    _origin distance (markerPos _x) < PATROL_SECTOR_RANGE
};

{
    [_group, markerPos _x, PATROL_WAYPOINT_PLACEMENT, ["MOVE"], ["NORMAL", "SAFE", "YELLOW", 30]] call KPLIB_fnc_enemy_addWaypoints;
} forEach _sectors;

[_group, _origin, PATROL_WAYPOINT_PLACEMENT, ["MOVE"], ["UNCHANGED", "UNCHANGED", "NO CHANGE", 100]] call KPLIB_fnc_enemy_addWaypoints;
[_group, _origin, PATROL_WAYPOINT_PLACEMENT, ["CYCLE"]] call KPLIB_fnc_enemy_addWaypoints;
