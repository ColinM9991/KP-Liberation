/*
    File: fn_fob_getLocationName.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the name of the FOB at a position, or of the sector right next to it.

    Parameter(s):
        _position - Position to name [POSITION, defaults to [0, 0, 0]]

    Returns:
        Location name [STRING]
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

private _name = [_position] call KPLIB_fnc_fob_getName;

if (_name isNotEqualTo "") exitWith {
    ["FOB", _name] joinString " "
};

markerText ([LOCATION_SECTOR_RADIUS, _position] call KPLIB_fnc_campaign_getNearestSector)
