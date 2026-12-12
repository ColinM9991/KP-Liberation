/*
    File: fn_logistics_updateMarkers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Updates the local map markers of the logistics module.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (KPLIB_param_mapMarkers) then {
    private _potato = PGVAR(potato, objNull);

    POTATO_MARKER setMarkerPosLocal ([markers_reset, getPosATL _potato] select (alive _potato));
    [] call KPLIB_fnc_logistics_updateVehicleMarkers;
};

if (KPLIB_param_mobileRespawn) then {
    [] call KPLIB_fnc_logistics_updateRespawnMarkers;
};
