/*
    File: fn_enemy_showBattlegroup.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_enemy_event_battlegroupSpawned handler on clients. Announces the battlegroup and marks
        where it started for a while.

    Parameter(s):
        _marker - Spawn point marker of the battlegroup [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_marker", "", [""]]
];

BATTLEGROUP_MARKER setMarkerPosLocal (markerPos _marker);

["lib_battlegroup", [markerText ([10000, markerPos _marker] call KPLIB_fnc_campaign_getNearestSector)]] call BIS_fnc_showNotification;

[{
    BATTLEGROUP_MARKER setMarkerPosLocal markers_reset;
}, [], BATTLEGROUP_MARKER_TIME] call CBA_fnc_waitAndExecute;
