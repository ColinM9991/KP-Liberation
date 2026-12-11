/*
    File: fn_enemy_directBattlegroup.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sends a group to attack the player FOB or sector nearest to it and warns the players of the
        incoming attack.

    Parameter(s):
        _group - Group to send [GROUP, defaults to grpNull]

    Returns:
        Nothing
*/

params [
    ["_group", grpNull, [grpNull]]
];

if (isNull _group) exitWith {};

private _objective = [getPos (leader _group)] call KPLIB_fnc_enemy_getNearestObjective;

if (_objective isEqualTo []) exitWith {};

_group setVariable ["KPLIB_isBattleGroup", true];

["KPLIB_enemy_event_attackIncoming", [_objective]] call CBA_fnc_globalEvent;

[_group] call KPLIB_fnc_enemy_resetWaypoints;
[_group, _objective, 100, ["MOVE"], ["NORMAL", "AWARE", "YELLOW", 30]] call KPLIB_fnc_enemy_addWaypoints;
[_group, _objective, 100, ["SAD", "SAD", "SAD", "CYCLE"]] call KPLIB_fnc_enemy_addWaypoints;
