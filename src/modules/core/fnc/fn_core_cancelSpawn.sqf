/*
    File: fn_core_cancelSpawn.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Stops the spawning of a group, so that no further unit of it is created.

    Parameter(s):
        _group - Group to stop [GROUP, defaults to grpNull]

    Returns:
        Nothing
*/

params [
    ["_group", grpNull, [grpNull]]
];

if (isNull _group) exitWith {};

_group setVariable ["KPLIB_core_spawning", nil];
