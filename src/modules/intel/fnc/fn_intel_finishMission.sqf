/*
    File: fn_intel_finishMission.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Ends a running secondary mission and pays out its rewards.

    Parameter(s):
        _name - Name of the mission [STRING, defaults to ""]
        _notification - Notification class with the outcome, "" for none [STRING, defaults to ""]
        _rewards - Rewards as [name, amount] pairs [ARRAY of ARRAYs, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_name", MISSION_NONE, [""]],
    ["_notification", "", [""]],
    ["_rewards", [], [[]]]
];

if !([_name] call KPLIB_fnc_intel_isTaskRunning) exitWith {};

deleteMarker format ["%1_%2", MISSION_MARKER, _name];
deleteMarker format ["%1_%2", MISSION_ZONE_MARKER, _name];

[_rewards] call KPLIB_fnc_intel_applyRewards;

if (_rewards isNotEqualTo []) then {
    ["stats_secondary_objectives"] call KPLIB_fnc_campaign_addStat;
    ["STR_JOURNAL_MISSION"] call KPLIB_fnc_campaign_addJournalEntry;
};

private _running = PGVAR(running, []) - [_name];

PSVAR(running, _running);

if (_notification isNotEqualTo "") then {
    ["KPLIB_core_event_notificationRequested", [_notification, []]] call CBA_fnc_globalEvent;
};

[{
    [] call KPLIB_fnc_persistence_save;
}, [], MISSION_SAVE_DELAY] call CBA_fnc_waitAndExecute;
