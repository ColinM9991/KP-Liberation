/*
    File: fn_logistics_updateMarkers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Updates the local map markers of the logistics module.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (!KPLIB_param_mapMarkers && {!KPLIB_param_mobileRespawn}) exitWith {};

private _empty = [];
private _respawns = [];
private _classes = GVAR(markedVehicleClasses);
private _mobileClasses = [KPLIB_b_mobileRespawn, KPLIB_b_potato01];

{
    private _type = typeOf _x;

    if (
        KPLIB_param_mapMarkers
        && {_type in _classes}
        && {alive _x}
        && {crew _x isEqualTo []}
        && {_x distance2D startbase > STARTBASE_RADIUS}
    ) then {
        _empty pushBack _x;
    };

    if (KPLIB_param_mobileRespawn && {_type in _mobileClasses} && {[_x] call KPLIB_fnc_logistics_isMobileRespawn}) then {
        _respawns pushBack _x;
    };
} forEach vehicles;

if (KPLIB_param_mapMarkers) then {
    private _potato = PGVAR(potato, objNull);
    private _position = if (alive _potato) then [{getPosATL _potato}, {markers_reset}];

    POTATO_MARKER setMarkerPosLocal _position;
    [_empty] call KPLIB_fnc_logistics_updateVehicleMarkers;
};

if (KPLIB_param_mobileRespawn) then {
    [_respawns] call KPLIB_fnc_logistics_updateRespawnMarkers;
};
