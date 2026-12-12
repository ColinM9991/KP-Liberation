/*
    File: fn_civilian_getTown.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Finds the city or capital a position belongs to.

    Parameter(s):
        _position - Position to look around [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Sector marker of the town, "" when none is near [STRING]
*/

#include "..\defines.hpp"


params [
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

private _towns = ((KPLIB_sectors_capital + KPLIB_sectors_city) apply {[(markerPos _x) distance2D _position, _x]}) select {(_x select 0) < TOWN_RANGE};

if (_towns isEqualTo []) exitWith {""};

_towns sort true;

(_towns select 0) select 1
