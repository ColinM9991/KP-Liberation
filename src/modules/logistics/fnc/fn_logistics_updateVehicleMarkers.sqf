/*
    File: fn_logistics_updateVehicleMarkers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Marks the empty vehicles of the player preset away from the start base on the local map.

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
    GVAR(vehicleMarkers),
    EMPTY_VEHICLE_MARKER_PREFIX,
    {
        params [
            ["_marker", "", [""]],
            ["_vehicle", objNull, [objNull]]
        ];

        _marker setMarkerColorLocal "ColorKhaki";
        _marker setMarkerTypeLocal "mil_dot";
        _marker setMarkerSizeLocal [0.75, 0.75];
        _marker setMarkerTextLocal getText (configOf _vehicle >> "displayName");
    }
] call KPLIB_fnc_logistics_syncVehicleMarkers;

SVAR(vehicleMarkers, _markers);
