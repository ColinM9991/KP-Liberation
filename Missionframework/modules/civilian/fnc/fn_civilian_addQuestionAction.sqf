/*
    File: fn_civilian_addQuestionAction.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_core_event_playerSpawned handler on clients. Adds the action to question the civilian the
        player looks at. Each civilian answers once.

    Parameter(s):
        _player - Player unit [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_player", objNull, [objNull]]
];

_player addAction [
    format ["<t color='#FFFF00'>%1</t>", localize "STR_CIV_QUESTION"],
    {
        ["KPLIB_civilian_event_questioned", [cursorObject, player]] call CBA_fnc_serverEvent;
    },
    nil,
    QUESTION_ACTION_PRIORITY,
    true,
    true,
    "",
    format [
        "alive cursorObject && {cursorObject isKindOf 'CAManBase'} && {!isPlayer cursorObject} && {(side (group cursorObject)) isEqualTo KPLIB_side_civilian} && {(_originalTarget distance cursorObject) < %1} && {!(cursorObject getVariable ['KPLIB_civilian_questioned', false])}",
        QUESTION_RANGE
    ]
];
