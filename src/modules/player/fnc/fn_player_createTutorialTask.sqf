/*
    File: fn_player_createTutorialTask.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates a task of the commander tutorial for all players. Its texts come from
        CfgTaskDescriptions unless a title is given.

    Parameter(s):
        _task - Task id [STRING, defaults to ""]
        _parent - Parent task id [STRING, defaults to ""]
        _type - Task type that selects the icon [STRING, defaults to "default"]
        _destination - Position or [object, true] to mark [ARRAY or OBJECT, defaults to objNull]
        _assign - Assign the task and announce it [BOOL, defaults to true]
        _title - Title that replaces the one from CfgTaskDescriptions [STRING, defaults to ""]

    Returns:
        Nothing
*/

params [
    ["_task", "", [""]],
    ["_parent", "", [""]],
    ["_type", "default", [""]],
    ["_destination", objNull, [objNull, []]],
    ["_assign", true, [false]],
    ["_title", "", [""]]
];

[
    allPlayers,
    [[_task, _parent], _task] select (_parent isEqualTo ""),
    ["", ["", _title]] select (_title isNotEqualTo ""),
    _destination,
    ["CREATED", "ASSIGNED"] select _assign,
    [-1, 0] select _assign,
    _assign,
    _type,
    true
] call BIS_fnc_taskCreate;
