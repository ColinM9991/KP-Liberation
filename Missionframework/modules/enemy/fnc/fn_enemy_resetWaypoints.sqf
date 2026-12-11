/*
    File: fn_enemy_resetWaypoints.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Removes every waypoint of a group and lets its units follow the leader again.

    Parameter(s):
        _group - Group to reset [GROUP, defaults to grpNull]

    Returns:
        Nothing
*/

params [
    ["_group", grpNull, [grpNull]]
];

{
    deleteWaypoint _x;
} forEachReversed (waypoints _group);

{
    _x doFollow (leader _group);
} forEach (units _group);
