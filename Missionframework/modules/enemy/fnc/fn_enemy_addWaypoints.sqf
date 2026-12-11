/*
    File: fn_enemy_addWaypoints.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds a run of waypoints at one position to a group. The settings apply to every waypoint of
        the run, and whatever is left out stays as the group has it.

    Parameter(s):
        _group - Group to give the waypoints to [GROUP, defaults to grpNull]
        _position - Position of the waypoints [ARRAY, defaults to [0, 0, 0]]
        _radius - Placement radius around the position [NUMBER, defaults to 0]
        _types - One waypoint type per waypoint [ARRAY, defaults to ["MOVE"]]
        _settings - Speed, behaviour, combat mode and completion radius [ARRAY, defaults to []]

    Returns:
        Nothing
*/

params [
    ["_group", grpNull, [grpNull]],
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_radius", 0, [0]],
    ["_types", ["MOVE"], [[]]],
    ["_settings", [], [[]]]
];

_settings params [
    ["_speed", "UNCHANGED", [""]],
    ["_behaviour", "UNCHANGED", [""]],
    ["_combatMode", "NO CHANGE", [""]],
    ["_completionRadius", -1, [0]]
];

{
    private _waypoint = _group addWaypoint [_position, _radius];
    _waypoint setWaypointType _x;
    _waypoint setWaypointSpeed _speed;
    _waypoint setWaypointBehaviour _behaviour;
    _waypoint setWaypointCombatMode _combatMode;

    if (_completionRadius >= 0) then {
        _waypoint setWaypointCompletionRadius _completionRadius;
    };
} forEach _types;
