/*
    File: fn_core_getUnitsCount.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Counts the units of a side within a radius of a position, including vehicle crews. Captives and anything above UNIT_COUNT_MAX_ALTITUDE are ignored.

    Parameter(s):
        _pos - Position to count around [ARRAY, defaults to [0, 0, 0]]
        _radius - Radius to count within [NUMBER, defaults to 100]
        _side - Side to count [SIDE, defaults to KPLIB_side_player]

    Returns:
        Number of units [NUMBER]
*/

#include "..\defines.hpp"

params [
    ["_pos", [0, 0, 0], [[]], [2, 3]],
    ["_radius", 100, [0]],
    ["_side", KPLIB_side_player, [sideEmpty]]
];

([_pos, _radius, [_side]] call KPLIB_fnc_core_countUnitsBySide) select 0
