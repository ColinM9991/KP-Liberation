/*
    File: fn_civilian_addQuestionAction.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_core_event_playerSpawned handler on clients. Adds the action to question a civilian.

    Parameter(s):
        _player - Player unit [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_player", objNull, [objNull]]
];

[
    _player,
    "questionCivilian",
    localize "STR_CIV_QUESTION",
    {
        ["KPLIB_civilian_event_questioned", [cursorObject, player]] call CBA_fnc_serverEvent;
    },
    format [
        "alive cursorObject && {cursorObject isKindOf 'CAManBase'} && {!isPlayer cursorObject} && {(side (group cursorObject)) isEqualTo KPLIB_side_civilian} && {(_originalTarget distance cursorObject) < %1} && {!(cursorObject getVariable ['KPLIB_civilian_questioned', false])}",
        QUESTION_RANGE
    ],
    QUESTION_ACTION_PRIORITY,
    "field",
    "#FFFF00",
    "",
    [],
    false,
    true
] call KPLIB_fnc_core_addPlayerAction;
