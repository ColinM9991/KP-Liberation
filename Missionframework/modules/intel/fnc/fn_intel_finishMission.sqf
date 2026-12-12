/*
    File: fn_intel_finishMission.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Ends the running secondary mission: clears its markers, pays out its rewards, tells the players how it went and saves the campaign.

    Parameter(s):
        _notification - Notification class with the outcome [STRING, defaults to ""]
        _rewards - Rewards as [name, amount] pairs [ARRAY of ARRAYs, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_notification", "", [""]],
    ["_rewards", [], [[]]]
];

deleteMarker MISSION_MARKER;
deleteMarker MISSION_ZONE_MARKER;

["stats_secondary_objectives"] call KPLIB_fnc_campaign_addStat;
[_rewards] call KPLIB_fnc_intel_applyRewards;

PSVAR(mission, MISSION_NONE);

["KPLIB_core_event_notificationRequested", [_notification, []]] call CBA_fnc_globalEvent;

[{
    [] call KPLIB_fnc_persistence_save;
}, [], MISSION_SAVE_DELAY] call CBA_fnc_waitAndExecute;
