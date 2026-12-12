/*
    File: fn_core_getClearableObjects.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the trees, bushes and rocks a terrain clearance would hide.

    Parameter(s):
        _position  - Center of the clearance [POSITION, defaults to [0, 0, 0]]
        _radius    - Radius of the clearance [NUMBER, defaults to 0]

    Returns:
        Terrain objects [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_radius", 0, [0]]
];

nearestTerrainObjects [_position, CLEARANCE_TYPES, _radius, false, true]
