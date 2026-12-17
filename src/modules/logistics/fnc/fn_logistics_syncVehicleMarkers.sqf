/*
    File: fn_logistics_syncVehicleMarkers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-17
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Keeps one local marker per vehicle and removes markers for vehicles no longer shown.

    Parameter(s):
        _vehicles - Vehicles to mark [ARRAY of OBJECTs, defaults to []]
        _previous - Previous marker positions [HASHMAP, defaults to createHashMap]
        _prefix - Marker name prefix [STRING, defaults to ""]
        _onCreate - Sets the initial marker style [CODE, defaults to {}]
        _onMove - Updates the marker label when its position changes [CODE, defaults to {}]

    Returns:
        Current marker positions keyed by marker name [HASHMAP]
*/

#include "..\defines.hpp"

params [
    ["_vehicles", [], [[]]],
    ["_previous", createHashMap, [createHashMap]],
    ["_prefix", "", [""]],
    ["_onCreate", {}, [{}]],
    ["_onMove", {}, [{}]]
];

private _markers = createHashMap;

{
    private _id = _x getVariable ["KPLIB_logistics_markerId", -1];

    if (_id isEqualTo -1) then {
        _id = GVAR(nextMarkerId);
        SVAR(nextMarkerId, _id + 1);
        _x setVariable ["KPLIB_logistics_markerId", _id];
    };

    private _marker = format ["%1%2", _prefix, _id];
    private _position = getPosATL _x;
    private _oldPosition = _previous getOrDefault [_marker, []];

    if (_oldPosition isEqualTo []) then {
        createMarkerLocal [_marker, _position];
        [_marker, _x] call _onCreate;
    };

    if (_oldPosition isNotEqualTo _position) then {
        _marker setMarkerPosLocal _position;
        [_marker, _x] call _onMove;
    };

    _markers set [_marker, _position];
} forEach _vehicles;

{
    if !(_x in _markers) then {
        deleteMarkerLocal _x;
    };
} forEach _previous;

_markers
