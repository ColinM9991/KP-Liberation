/*
    File: fn_intel_markMission.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Marks the rough area of a running secondary mission on the map and announces the mission.

    Parameter(s):
        _name - Name of the mission [STRING, defaults to ""]
        _position - Position of the objective [ARRAY, defaults to [0, 0, 0]]
        _notification - Notification class that announces the mission [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_name", MISSION_NONE, [""]],
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_notification", "", [""]]
];

private _markerPosition = _position getPos [random MISSION_MARKER_OFFSET, random 360];

private _marker = createMarker [format ["%1_%2", MISSION_MARKER, _name], _markerPosition];
_marker setMarkerTypeLocal "hd_unknown";
_marker setMarkerColor KPLIB_color_enemyActive;

private _zone = createMarker [format ["%1_%2", MISSION_ZONE_MARKER, _name], _markerPosition];
_zone setMarkerShapeLocal "ELLIPSE";
_zone setMarkerBrushLocal "FDiagonal";
_zone setMarkerSizeLocal [MISSION_ZONE_SIZE, MISSION_ZONE_SIZE];
_zone setMarkerColor KPLIB_color_enemyActive;

["KPLIB_core_event_notificationRequested", [_notification, [markerText ([10000, _markerPosition] call KPLIB_fnc_campaign_getNearestSector)]]] call CBA_fnc_globalEvent;
