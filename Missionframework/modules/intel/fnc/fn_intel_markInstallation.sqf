/*
    File: fn_intel_markInstallation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Marks the rough place of an enemy installation the players know of on the map.

    Parameter(s):
        _kind - Kind of installation [STRING, defaults to ""]
        _sector - Sector the installation belongs to [STRING, defaults to ""]
        _position - Position of the installation [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_kind", "", [""]],
    ["_sector", "", [""]],
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

private _name = INSTALLATION_MARKER_PREFIX + _sector;

if (_name in allMapMarkers) exitWith {};

private _marker = createMarker [_name, _position getPos [random INSTALLATION_MARKER_OFFSET, random 360]];

_marker setMarkerTypeLocal INSTALLATION_MARKER_TYPE;
_marker setMarkerColorLocal KPLIB_color_enemyActive;
_marker setMarkerText (localize ([_kind] call KPLIB_fnc_enemy_getInstallationTitle));
