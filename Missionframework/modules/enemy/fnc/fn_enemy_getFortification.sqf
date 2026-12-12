/*
    File: fn_enemy_getFortification.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns how far the enemy has fortified a sector.

    Parameter(s):
        _marker - Sector marker [STRING, defaults to ""]

    Returns:
        Fortification level from 0 to 3 [NUMBER]
*/

#include "..\defines.hpp"


params [
    ["_marker", "", [""]]
];

GVAR(fortifications) getOrDefault [_marker, 0]
