/*
    File: fn_core_removeDefenders.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Deletes the surviving members of a defender squad.

    Parameter(s):
        _group - Defender squad [GROUP, defaults to grpNull]

    Returns:
        Nothing
*/

params [
    ["_group", grpNull, [grpNull]]
];

[_group] call KPLIB_fnc_core_cancelSpawn;

{
    deleteVehicle _x;
} forEach ((units _group) select {alive _x});
