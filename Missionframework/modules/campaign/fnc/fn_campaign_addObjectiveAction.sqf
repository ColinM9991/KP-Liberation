/*
    File: fn_campaign_addObjectiveAction.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_core_event_playerSpawned handler on clients. Adds the hold action to secure a sector objective.

    Parameter(s):
        _player - Player unit [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_player", objNull, [objNull]]
];

if (isNull _player) exitWith {};

[
    _player,
    localize "STR_OBJECTIVE_ACTION",
    OBJECTIVE_ICON,
    OBJECTIVE_ICON,
    "!isNull ([] call KPLIB_fnc_campaign_getNearObjective) && {isNull (objectParent player)}",
    "!isNull ([] call KPLIB_fnc_campaign_getNearObjective) && {isNull (objectParent player)}",
    {},
    {},
    {
        ["KPLIB_campaign_event_objectiveSecureRequested", [[] call KPLIB_fnc_campaign_getNearObjective, player]] call CBA_fnc_serverEvent;
    },
    {},
    [],
    OBJECTIVE_HOLD_TIME,
    OBJECTIVE_ACTION_PRIORITY,
    false,
    false
] call BIS_fnc_holdActionAdd;
