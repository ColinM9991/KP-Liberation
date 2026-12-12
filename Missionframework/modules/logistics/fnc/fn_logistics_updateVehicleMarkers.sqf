/*
    File: fn_logistics_updateVehicleMarkers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Marks the empty vehicles of the player preset away from the start base on the local map.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _classes = GVAR(markedVehicleClasses);
private _vehicles = vehicles select {
    alive _x
    && {toLower (typeOf _x) in _classes}
    && {crew _x isEqualTo []}
    && {_x distance2D startbase > STARTBASE_RADIUS}
};
private _markers = GVAR(vehicleMarkers);

if (count _vehicles isNotEqualTo count _markers) then {
    {
        deleteMarkerLocal _x;
    } forEach _markers;

    _markers = [];
    {
        private _marker = createMarkerLocal [format ["%1%2", EMPTY_VEHICLE_MARKER_PREFIX, _forEachIndex], markers_reset];
        _marker setMarkerColorLocal "ColorKhaki";
        _marker setMarkerTypeLocal "mil_dot";
        _marker setMarkerSizeLocal [0.75, 0.75];
        _markers pushBack _marker;
    } forEach _vehicles;

    SVAR(vehicleMarkers, _markers);
};

{
    private _marker = _markers select _forEachIndex;
    _marker setMarkerPosLocal (getPos _x);
    _marker setMarkerTextLocal getText (configOf _x >> "displayName");
} forEach _vehicles;
