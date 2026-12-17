/*
    File: fn_logistics_updateRespawnMarkers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Marks the mobile respawn vehicles players can deploy at on the local map.

    Parameter(s):
        _vehicles - Vehicles to mark [ARRAY of OBJECTs, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_vehicles", [], [[]]]
];

private _markers = [
    _vehicles,
    GVAR(respawnMarkers),
    RESPAWN_MARKER_PREFIX,
    {
        params [
            ["_marker", "", [""]]
        ];

        _marker setMarkerTypeLocal "mil_end";
        _marker setMarkerColorLocal "ColorYellow";
    },
    {
        params [
            ["_marker", "", [""]],
            ["_vehicle", objNull, [objNull]]
        ];

        _marker setMarkerTextLocal format ["%1 %2", localize "STR_RESPAWN_TRUCK", mapGridPosition _vehicle];
    }
] call KPLIB_fnc_logistics_syncVehicleMarkers;

SVAR(respawnMarkers, _markers);
