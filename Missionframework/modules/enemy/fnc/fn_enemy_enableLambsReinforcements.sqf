/*
    File: fn_enemy_enableLambsReinforcements.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Lets a group call for and answer reinforcement requests of LAMBS Danger.

    Parameter(s):
        _group - Group to set up [GROUP, defaults to grpNull]

    Returns:
        Nothing
*/

params [
    ["_group", grpNull, [grpNull]]
];

if (isNull _group) exitWith {};

(leader _group) setVariable ["lambs_danger_dangerRadio", true, true];
_group setVariable ["lambs_danger_enableGroupReinforce", true, true];
