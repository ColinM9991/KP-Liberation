/*
    File: fn_enemy_startBattlegroupSquad.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sends a battlegroup squad towards its objective once all its units are spawned.

    Parameter(s):
        _holder - Group and spawn position as [group, position] [ARRAY, defaults to []]

    Returns:
        Nothing
*/

params [
    ["_holder", [], [[]]]
];

_holder params [
    ["_group", grpNull, [grpNull]]
];

if (isNull _group) exitWith {};

[_group] call KPLIB_fnc_enemy_enableLambsReinforcements;
[_group] call KPLIB_fnc_enemy_directBattlegroup;
