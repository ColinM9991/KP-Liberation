/*
    File: fn_enemy_watchGroupDetection.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Marks an enemy group once it first detects a player unit, so sighting scans only look at groups that have seen players.

    Parameter(s):
        _group - Enemy group [GROUP, defaults to grpNull]

    Returns:
        Nothing
*/

params [
    ["_group", grpNull, [grpNull]]
];

if (isNull _group) exitWith {};

_group addEventHandler ["EnemyDetected", {
    params ["_group", "_enemy"];

    if (
        _group getVariable ["KPLIB_enemy_hasDetected", false]
        || {(side group _enemy) isNotEqualTo KPLIB_side_player}
    ) exitWith {};

    _group setVariable ["KPLIB_enemy_hasDetected", true, true];
}];
