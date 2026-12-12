/*
    File: fn_logistics_updateRespawnMarkers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Marks the mobile respawn vehicles players can deploy at on the local map.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _vehicles = [] call KPLIB_fnc_logistics_getMobileRespawns;
private _markers = GVAR(respawnMarkers);

if (count _vehicles isNotEqualTo count _markers) then {
    {
        deleteMarkerLocal _x;
    } forEach _markers;

    _markers = [];
    {
        private _marker = createMarkerLocal [format ["%1%2", RESPAWN_MARKER_PREFIX, _forEachIndex], markers_reset];
        _marker setMarkerTypeLocal "mil_end";
        _marker setMarkerColorLocal "ColorYellow";
        _markers pushBack _marker;
    } forEach _vehicles;

    SVAR(respawnMarkers, _markers);
};

{
    private _marker = _markers select _forEachIndex;
    _marker setMarkerPosLocal (getPosATL _x);
    _marker setMarkerTextLocal format ["%1 %2", localize "STR_RESPAWN_TRUCK", mapGridPosition _x];
} forEach _vehicles;
