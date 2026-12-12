/*
    File: fn_enemy_routePatrol.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gives a spawned patrol the waypoints of its job.

    Parameter(s):
        _group - Patrol group [GROUP, defaults to grpNull]
        _job - Job in the format of KPLIB_fnc_enemy_getPatrolJob [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_group", grpNull, [grpNull]],
    ["_job", [], [[]]]
];

if (isNull _group) exitWith {};

[_group] call KPLIB_fnc_core_resetWaypoints;

_job params [
    ["_kind", "patrol", [""]],
    ["_target", [0, 0, 0], [[]]]
];

switch (_kind) do {
    case "reinforce": {
        [_group, _target, REINFORCEMENT_WAYPOINT_PLACEMENT, ["MOVE"], ["FULL", "SAFE", "YELLOW", 30]] call KPLIB_fnc_core_addWaypoints;
        [_group, _target, REINFORCEMENT_WAYPOINT_PLACEMENT, ["SAD", "SAD", "CYCLE"], ["LIMITED"]] call KPLIB_fnc_core_addWaypoints;
    };
    case "investigate": {
        [_group, _target, JOB_WAYPOINT_PLACEMENT, ["MOVE"], ["NORMAL", "AWARE", "YELLOW", 50]] call KPLIB_fnc_core_addWaypoints;
        [_group, _target, JOB_WAYPOINT_PLACEMENT, ["SAD"], ["LIMITED"]] call KPLIB_fnc_core_addWaypoints;
    };
    case "checkpoint": {
        [_group, _target, 0, ["MOVE"], ["NORMAL", "SAFE", "YELLOW", 20]] call KPLIB_fnc_core_addWaypoints;
        [_group, _target, 0, ["HOLD"]] call KPLIB_fnc_core_addWaypoints;
    };
    case "resupply";
    case "escort": {
        [_group, _target, JOB_WAYPOINT_PLACEMENT, ["MOVE"], ["NORMAL", "SAFE", "YELLOW", 30]] call KPLIB_fnc_core_addWaypoints;
    };
    default {
        private _origin = getPosATL (leader _group);
        private _sectors = ([] call KPLIB_fnc_campaign_getEnemySectors) select {
            _origin distance (markerPos _x) < PATROL_SECTOR_RANGE
        };

        {
            [_group, markerPos _x, PATROL_WAYPOINT_PLACEMENT, ["MOVE"], ["NORMAL", "SAFE", "YELLOW", 30]] call KPLIB_fnc_core_addWaypoints;
        } forEach _sectors;

        [_group, _origin, PATROL_WAYPOINT_PLACEMENT, ["MOVE"], ["UNCHANGED", "UNCHANGED", "NO CHANGE", 100]] call KPLIB_fnc_core_addWaypoints;
        [_group, _origin, PATROL_WAYPOINT_PLACEMENT, ["CYCLE"]] call KPLIB_fnc_core_addWaypoints;
    };
};
