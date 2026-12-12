/*
    File: fn_enemy_showIncoming.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_enemy_event_attackIncoming handler on clients. Announces the attack and marks its
        destination for a while, at most once per notification interval.

    Parameter(s):
        _destination - Position the enemy attacks [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_destination", [0, 0, 0], [[]]]
];

if (time <= GVAR(lastIncomingTime) + INCOMING_NOTIFICATION_INTERVAL) exitWith {};

SVAR(lastIncomingTime, time);

["lib_incoming", [[_destination] call KPLIB_fnc_fob_getLocationName]] call BIS_fnc_showNotification;

private _marker = createMarkerLocal ["opfor_incoming_marker", _destination];
_marker setMarkerTypeLocal "selector_selectedMission";
_marker setMarkerColorLocal KPLIB_color_enemyActive;

[{
    deleteMarkerLocal _this;
}, _marker, INCOMING_MARKER_TIME] call CBA_fnc_waitAndExecute;
