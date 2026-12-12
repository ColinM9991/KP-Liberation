/*
    File: fn_core_isGroupSpawning.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks whether units of a group are still waiting to be spawned.

    Parameter(s):
        _group - Group to check [GROUP, defaults to grpNull]

    Returns:
        True while the group is being spawned [BOOL]
*/

params [
    ["_group", grpNull, [grpNull]]
];

_group getVariable ["KPLIB_core_spawning", false]
