/*
    File: fn_enemy_startBattlegroupSquad.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sends a battlegroup squad towards its target once all its units are spawned.

    Parameter(s):
        _group - Squad [GROUP, defaults to grpNull]
        _destination - Position to attack, [] for the nearest player FOB or sector [ARRAY, defaults to []]

    Returns:
        Nothing
*/

params [
    ["_group", grpNull, [grpNull]],
    ["_destination", [], [[]]]
];

if (isNull _group) exitWith {};

[_group] call KPLIB_fnc_enemy_enableLambsReinforcements;
[_group, _destination] call KPLIB_fnc_enemy_directBattlegroup;

private _headlessClient = [] call KPLIB_fnc_core_getLessLoadedHC;

if (!isNull _headlessClient) then {
    _group setGroupOwner (owner _headlessClient);
};
