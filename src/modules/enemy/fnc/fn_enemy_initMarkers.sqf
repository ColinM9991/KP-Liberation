/*
    File: fn_enemy_initMarkers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the local battlegroup marker and starts marking the map grids in which enemy groups
        were sighted.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _marker = createMarkerLocal [BATTLEGROUP_MARKER, markers_reset];
_marker setMarkerTypeLocal "mil_unknown";
_marker setMarkerColorLocal KPLIB_color_enemyActive;

SVAR(sightingMarkers, []);

[] call KPLIB_fnc_enemy_updateSightings;
